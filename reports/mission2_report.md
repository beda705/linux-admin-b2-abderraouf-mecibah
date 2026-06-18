**Auteur :** Abderraouf MECIBAH | **Date :** 2026-06-18 | **Niveau :** B2

---

##  Mission 2 — Gestion des utilisateurs & des groupes

### 1. Exécution du script et création de l'environnement
```bash
$ sudo ./scripts/create_users.sh
--- DEBUT DU SCRIPT ---
Groupes devteam et ops créés !
BAD PASSWORD: The password contains the user name in some form
BAD PASSWORD: The password is shorter than 8 characters
BAD PASSWORD: The password contains the user name in some form
Utilisateurs créés et mots de passe configurés
Alice a été ajoutée au groupe ops
Dossier /opt/devproject configuré
--- VERIFICATIONS ---
uid=2001(alice) gid=3001(devteam) groups=3001(devteam),3002(ops)
uid=2002(bob) gid=3001(devteam) groups=3001(devteam)
uid=2003(charlie) gid=3002(ops) groups=3002(ops)
drwxrwx--- 2 root devteam 4096 Jun 18 09:38 /opt/devproject
--- FIN DU SCRIPT ---


### 2. Vérification des comptes (`id`)

```bash
$ id alice; id bob; id charlie
uid=2001(alice) gid=3001(devteam) groups=3001(devteam),3002(ops)
uid=2002(bob) gid=3001(devteam) groups=3001(devteam)
uid=2003(charlie) gid=3002(ops) groups=3002(ops)

```

### 3. Idempotence — Relance du script

Au second lancement, le script détecte l'existence des users

```bash
$ sudo ./scripts/create_users.sh
--- DEBUT DU SCRIPT ---
groupadd: group 'devteam' already exists
groupadd: group 'ops' already exists
Groupes devteam et ops créés !
useradd: user 'alice' already exists
BAD PASSWORD: The password contains the user name in some form
useradd: user 'bob' already exists
BAD PASSWORD: The password is shorter than 8 characters
useradd: user 'charlie' already exists
BAD PASSWORD: The password contains the user name in some form
Utilisateurs créés et mots de passe configurés
Alice a été ajoutée au groupe ops
Dossier /opt/devproject configuré
--- VERIFICATIONS ---
uid=2001(alice) gid=3001(devteam) groups=3001(devteam),3002(ops)
uid=2002(bob) gid=3001(devteam) groups=3001(devteam)
uid=2003(charlie) gid=3002(ops) groups=3002(ops)
drwxrwx--- 2 root devteam 4096 Jun 18 09:38 /opt/devproject
--- FIN DU SCRIPT ---


Le script utilise des conditions de vérification strictes (`getent group` et `id`). Si la ressource est détectée, la création est ignorée. Le script est donc totalement rejouable (idempotent).


---
