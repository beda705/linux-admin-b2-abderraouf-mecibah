# TP Linux Administration Réseau - Rendu Final

* **Nom :** MECIBAH
* **Prénom :** Abderraouf
* **Niveau :** B2
* **Date :** 18 Juin 2026

---

##  Résumé des Missions

* **Mission 2 (Utilisateurs & Groupes) :** Création automatisée via le script `create_users.sh` des comptes `alice`, `bob`, `charlie` avec leurs UID/GID spécifiques et configuration sécurisée de `/opt/devproject`.
* **Mission 3 (Permissions & ACL) :** Déploiement d'une arborescence collaborative sous `/srv/devproject/` exploitant le bit SGID, le Sticky Bit et une règle ACL sur mesure pour l'utilisateur `charlie`.
* **Mission 4 (Service Systemd) :** Développement d'un script démon `logwatcher.sh` géré en arrière-plan par Systemd pour auditer en continu les échecs d'authentification SSH.
* **Mission 5 (Sécurisation) :** Durcissement de la configuration SSH via `harden_ssh.sh` (interdiction root, désactivation des mots de passe) et déploiement d'un pare-feu restrictif avec UFW.
* **Mission Bonus (ACL avancées) :** Implémentation du mécanisme d'héritage persistant (Default ACLs) pour attribuer automatiquement des droits de lecture à un profil invité.

---

##  Prérequis d'exécution

* **Distribution Linux :** Ubuntu Server 22.04 LTS / Debian 12.
* **Privilèges :** Accès Superutilisateur obligatoire (`sudo`) pour l'ensemble des scripts de déploiement.
* **Dépendances système :** Outils standards POSIX (`acl`, `ufw`, `openssh-server`, `systemd`).

---

##  Tableau de synthèse

| Mission | Statut |
| :--- | :---: | 
| **Mission 2 — Gestion des utilisateurs & groupes** | ✅ |
| **Mission 3 — Système de fichiers & permissions** | ✅ | 
| **Mission 4 — Service systemd custom** | ✅ |
| **Mission 5 — Sécurisation SSH & Pare-feu** | ✅ |
| **Bonus — Option B (ACL avancées et héritage)** | ✅ |
