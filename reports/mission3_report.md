**Auteur :** Abderraouf MECIBAH | **Date :** 2026-06-18 | **Niveau :** B2

## 📁 Mission 3 — Système de fichiers & permissions avancées

### 1. Structure globale et permissions

```text
sudo ./scripts/setup_project.sh:
--- DEBUT DU SCRIPT ---
[SUCCÈS] Arborescence créée sous /srv/devproject/
[SUCCÈS] Propriétaires et droits POSIX appliqués.
[SUCCÈS] SGID et Sticky Bit activés.
[SUCCÈS] ACL configurée pour l'utilisateur charlie.
[SUCCÈS] Fichiers de test créés.
=== VERIFICATIONS FINALES ===
--- Structure et permissions globales ---
/srv/devproject:
total 24
drwxr-xr-x 6 root root    4096 Jun 18 09:58 .
drwxr-xr-x 4 root root    4096 Jun 18 09:58 ..
drwxrws--T+2 root devteam 4096 Jun 18 09:58 docs
drwx------ 2 root root    4096 Jun 18 09:58 logs
drwxr-x--- 2 root devteam 4096 Jun 18 09:58 releases
drwxrws--T 2 root devteam 4096 Jun 18 09:58 src

/srv/devproject/docs:
total 8
drwxrws--T+2 root devteam 4096 Jun 18 09:58 .
drwxr-xr-x 6 root root    4096 Jun 18 09:58 ..
-rw-r--r-- 1 root devteam    0 Jun 18 10:00 ARCHITECTURE.md

/srv/devproject/logs:
total 8
drwx------ 2 root root 4096 Jun 18 09:58 .
drwxr-xr-x 6 root root 4096 Jun 18 09:58 ..

/srv/devproject/releases:
total 8
drwxr-x--- 2 root devteam 4096 Jun 18 09:58 .
drwxr-xr-x 6 root root    4096 Jun 18 09:58 ..
-rw-r--r-- 1 root root       0 Jun 18 10:00 v1.0.tar.gz

/srv/devproject/src:
total 8
drwxrws--T 2 root devteam 4096 Jun 18 09:58 .
drwxr-xr-x 6 root root    4096 Jun 18 09:58 ..
-rw-r--r-- 1 root devteam    0 Jun 18 10:00 main.c
--- Vérification de l'ACL sur docs/ ---
getfacl: Removing leading '/' from absolute path names
# file: srv/devproject/docs
# owner: root
# group: devteam
# flags: -st
user::rwx
user:charlie:r-x
group::rwx
mask::rwx
other::---

--- FIN DU SCRIPT ---

```

* **`docs` et `src**` : Présentent les droits `drwxrwsrwt`. Le bit **`s`** valide l'activation du SGID et le **`t`** valide le Sticky Bit. Le symbole **`+`** sur `docs` indique une ACL active.



### 2. Vérification de l'ACL personnalisée

```bash
$ getfacl /srv/devproject/docs

vboxuser@LLLinux:~/linux_admin_b2_abderraouf_mecibah$ getfacl /srv/devproject/docs
getfacl: Removing leading '/' from absolute path names
# file: srv/devproject/docs
# owner: root
# group: devteam
# flags: -st
user::rwx
user:charlie:r-x
group::rwx
mask::rwx
other::---
default:user::rwx
default:user:charlie:r-x
default:user:viewer:r--
default:group::rwx
default:mask::rwx
default:other::---

```

### 3. Justification théorique : Intérêt du SGID

L'activation du bit **SGID** (Set Group ID) force tout fichier ou sous-dossier nouvellement créé à hériter dynamiquement du groupe propriétaire du répertoire parent (ici `devteam`). Cela supprime le besoin d'ajustements manuels des permissions lors d'un travail d'équipe.

---

