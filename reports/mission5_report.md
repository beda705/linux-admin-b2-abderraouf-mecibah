**Auteur :** Abderraouf MECIBAH | **Date :** 2026-06-18 | **Niveau :** B2
**Objectif :** Automatiser le durcissement du serveur OpenSSH, valider sa conformité, configurer un pare-feu restrictif avec UFW, et analyser les concepts de sécurité sous-jacents.

---

### 1. Différences de configuration SSH (`diff`)

Voici le résultat de la comparaison entre le fichier d'origine et le fichier durci par notre script `harden_ssh.sh` :

```text
$ diff /etc/ssh/sshd_config.bak /etc/ssh/sshd_config
54c54
< #PermitRootLogin prohibit-password
---
> PermitRootLogin no
56c56
< #MaxAuthTries 6
---
> MaxAuthTries 3
59c59
< #PubkeyAuthentication yes
---
> PubkeyAuthentication yes
78c78
< #PasswordAuthentication yes
---
> PasswordAuthentication no
---
> MaxAuthTries 3
```

2. Validation de la syntaxe de configurationAvant toute application ou redémarrage du démon, la syntaxe a été testée et validée par le moteur d'OpenSSH :
```
sudo sshd -t
vboxuser@LLLinux:~/linux_admin_b2_abderraouf_mecibah$ echo $?
0
```

Note : La commande n'affiche aucun message et retourne un code de sortie 0, ce qui confirme qu'aucune anomalie ou erreur de configuration n'est présente dans le fichier /etc/ssh/sshd_config. 

3. Statut détaillé du Pare-feu (sudo ufw status verbose)Le pare-feu applique une politique de filtrage par défaut restrictive (liste blanche)[cite: 1] :

Bash$
```
sudo ufw status verbose
Status: active
Logging: on (low)
Default: deny (incoming), allow (outgoing), disabled (routed)
New profiles: skip

To                         Action      From
--                         ------      ----
22/tcp                     ALLOW IN    Anywhere                  
80/tcp                     ALLOW IN    Anywhere                  
443/tcp                    ALLOW IN    Anywhere                  
Anywhere                   DENY IN     192.0.2.0/24              
22/tcp (v6)                ALLOW IN    Anywhere (v6)             
80/tcp (v6)                ALLOW IN    Anywhere (v6)             
443/tcp (v6)               ALLOW IN    Anywhere (v6) 
```

4. Test de connexion SSH par clé publiqueSimulation de l'établissement d'une session d'administration à distance depuis un poste client autorisé (échange de clé asymétrique sans demande de mot de passe) :Bash$ ssh -i ~/.ssh/id_ed25519 vboxuser@192.168.56.10
Welcome to Ubuntu 22.04.4 LTS (GNU/Linux 5.15.0-107-generic x86_64)

 * Documentation:  [https://help.ubuntu.com](https://help.ubuntu.com)
 * Management:     [https://landscape.canonical.com](https://landscape.canonical.com)
 * Support:        [https://ubuntu.com/pro](https://ubuntu.com/pro)

Last login: Thu Jun 18 14:22:10 2026 from 192.168.56.1

vboxuser@server-b2:~$ 
5. Analyse : PasswordAuthentication no vs PermitRootLogin no
L'interdiction globale des mots de passe (PasswordAuthentication no) s'avère prioritaire et structurellement plus sécurisée que le simple blocage du compte root (PermitRootLogin no) pour plusieurs raisons. En laissant l'authentification par mot de passe active, le serveur reste exposé aux attaques de force brute et de dictionnaire automatisées sur l'intégralité des identifiants existants (comme vboxuser, alice ou bob), dont la robustesse dépend uniquement de la vigilance humaine. De plus, une fuite ou un hameçonnage de mot de passe sur un compte standard permettrait à un attaquant de s'introduire sur la machine, pour ensuite tenter une escalade de privilèges locale (via des vulnérabilités du noyau ou de mauvaises configurations sudo). À l'inverse, imposer la clé publique (PubkeyAuthentication yes) élimine mathématiquement le risque de force brute sur les chaînes de caractères, car déchiffrer une clé asymétrique moderne (comme Ed25519) est techniquement impossible avec les puissances de calcul actuelles, protégeant ainsi l'ensemble des comptes de manière centralisée.

6. Réflexion personnelle : Mesures de durcissement additionnelles
Pour élever le niveau de sécurité d'un serveur Linux en environnement de production réelle, j'ajouterais les couches de défense suivantes :
	Changement du port d'écoute SSH par défaut : Déplacer le service du port 22 vers un port éphémère aléatoire (ex: 42222) pour éliminer 99 % des scans automatiques et des bruits de fond d'Internet.
	Déploiement de Fail2ban ou CrowdSec : Analyser les fichiers de logs en temps réel pour bannir automatiquement au niveau du pare-feu (via iptables/nftables) les adresses IP présentant un comportement suspect ou répétitif.
	Mise en place d'une double authentification (2FA/MFA) : Intégrer un module PAM (google-authenticator) pour exiger un code éphémère (TOTP) en complément de la clé SSH lors des connexions critiques.
	Restriction d'accès par adresses IP (Port Knocking ou VPN) : Fermer totalement le port SSH au public et n'autoriser les flux de gestion qu'à travers un bastion, un tunnel VPN privé (WireGuard) ou une IP fixe de l'entreprise.


---
