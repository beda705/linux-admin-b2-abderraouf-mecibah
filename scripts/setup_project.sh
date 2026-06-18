#!/bin/bash
#===============================================================================
# Script      : setup_project.sh
# Auteur      : Abderraouf MECIBAH
# Date        : 2026-06-18
# Desc        : Création du dossier collaboratif /srv/devproject et des permissions
#===============================================================================

# --- VERIFICATION ROOT ---
if [ "$EUID" -ne 0 ]; then
    echo "[ERREUR] Ce script doit être lancé en tant que root." >&2
    exit 1
fi

echo "--- DEBUT DU SCRIPT ---"

# 1. Création de l'arborescence demandée
mkdir -p /srv/devproject/src
mkdir -p /srv/devproject/docs
mkdir -p /srv/devproject/releases
mkdir -p /srv/devproject/logs
echo "[SUCCÈS] Arborescence créée sous /srv/devproject/"

# 2. Assignation des propriétaires (chown) et droits de base (chmod)
# Dossiers src/ et docs/ : Tout pour root et devteam, rien pour les autres (770)
chown root:devteam /srv/devproject/src
chown root:devteam /srv/devproject/docs
chmod 770 /srv/devproject/src
chmod 770 /srv/devproject/docs

# Dossier releases/ : Lecture seule pour devteam (750)
chown root:devteam /srv/devproject/releases
chmod 750 /srv/devproject/releases

# Dossier logs/ : Uniquement accessible par root (700)
chown root:root /srv/devproject/logs
chmod 700 /srv/devproject/logs
echo "[SUCCÈS] Propriétaires et droits POSIX appliqués."

# 3. Application du SGID (2) et du Sticky Bit (1)
# On les met sur src/ et docs/ pour le travail d'équipe
chmod g+s /srv/devproject/src
chmod +t /srv/devproject/src

chmod g+s /srv/devproject/docs
chmod +t /srv/devproject/docs
echo "[SUCCÈS] SGID et Sticky Bit activés."

# 4. Utilisation d'une ACL pour Charlie (groupe ops)
# Donne l'accès en lecture (r-x) sur le dossier docs/ uniquement
setfacl -m u:charlie:r-x /srv/devproject/docs
echo "[SUCCÈS] ACL configurée pour l'utilisateur charlie."

# 5. Création des fichiers de test demandés par le sujet
touch /srv/devproject/src/main.c
touch /srv/devproject/docs/ARCHITECTURE.md
touch /srv/devproject/releases/v1.0.tar.gz
echo "[SUCCÈS] Fichiers de test créés."

# 6. Affichage du récapitulatif pour ton rapport
echo "=== VERIFICATIONS FINALES ==="

echo "--- Structure et permissions globales ---"
ls -laR /srv/devproject

echo "--- Vérification de l'ACL sur docs/ ---"
getfacl /srv/devproject/docs

echo "--- FIN DU SCRIPT ---"
