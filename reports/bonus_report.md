**Auteur :** Abderraouf MECIBAH | **Date :** 18 Juin 2026 | **Niveau :** B2
**Objectif :** Étendre la Mission 3 en configurant des ACL par défaut (*Default ACLs*) sur les répertoires `/srv/devproject/src/` et `/srv/devproject/docs/` afin de garantir l'héritage automatique des permissions.

# Mission Bonus — ACL Avancées et Héritage automatique (Option B)

---

### 1. Implémentation technique et configuration des ACLs


```bash
# Création de l'utilisateur système restreint
sudo useradd -M -s /usr/bin/nologin viewer

# Configuration de l'héritage par défaut sur /srv/devproject/src
sudo setfacl -d -m u:charlie:r-x /srv/devproject/src
sudo setfacl -d -m u:viewer:r-- /srv/devproject/src

# Configuration de l'héritage par défaut sur /srv/devproject/docs
sudo setfacl -d -m u:charlie:r-x /srv/devproject/docs
sudo setfacl -d -m u:viewer:r-- /srv/devproject/docs
```

2. Test de création et validation de l'héritage
Pour démontrer l'efficacité de l'héritage automatique, nous avons simulé la création d'un nouveau fichier bonus_test.txt par l'utilisatrice alice dans le dossier src. L'analyse des permissions a ensuite été lue via getfacl (voir image_d419d6.png) :

Bash
# Création du fichier sous l'identité d'alice
sudo sudo -u alice touch /srv/devproject/src/bonus_test.txt

# Vérification des ACL appliquées sur le nouveau fichier
sudo getfacl /srv/devproject/src/bonus_test.txt
Sortie brute du terminal :
```
# file: srv/devproject/src/bonus_test.txt
# owner: alice
# group: devteam
user::rw-
user:charlie:r-x                #effective:r--
user:viewer:r--
group::rwx                      #effective:rw-
mask::rw-
other::---
```
3. Analyse et Conclusion du test
Le test est un succès total :

Héritage transparent : Le fichier bonus_test.txt a hérité des permissions sans qu'aucune commande manuelle n'ait été tapée après sa création.

Droits de Charlie : charlie obtient bien ses droits d'accès en lecture (r-x, limité à r-- par le masque d'écriture POSIX standard du fichier, ce qui valide la cohérence de sécurité).

Droits de Viewer : L'utilisateur externe viewer obtient strictement ses droits en lecture seule (r--).

