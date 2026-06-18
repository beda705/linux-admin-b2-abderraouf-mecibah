#!/bin/bash
#===============================================================================
# Script      : create_users.sh
# Auteur      :	Abderraouf Mecibah
# Date        : 18 Juin 2026
# Desc        : Création des groupes et des utilisateurs 
#===============================================================================

# --- VERIFICATION COMMANDE ROOT ---
# On vérifie si l'utilisateur est bien root (EUID = 0)
if [ "$EUID" -ne 0 ]; then
    echo "Erreur : Tu dois lancer ce script avec sudo !"
    exit 1
fi

echo "--- DEBUT DU SCRIPT ---"

# 1. CREATION DES GROUPES
# On crée les groupes avec l'option -g 

groupadd -g 3001 devteam
groupadd -g 3002 ops

echo "Groupes devteam et ops créés !"


# 2. CREATION DES UTILISATEURS
# -m pour créer le dossier /home
# -u pour choisir l'ID de l'utilisateur
# -g pour le groupe principal
# -s pour lui donner le terminal bash

# Création d'Alice
useradd -m -u 2001 -g devteam -s /bin/bash alice
echo "alice:alice123!" | chpasswd
chage -d 0 alice

# Création de Bob
useradd -m -u 2002 -g devteam -s /bin/bash bob
echo "bob:bob123!" | chpasswd
chage -d 0 bob

# Création de Charlie
useradd -m -u 2003 -g ops -s /bin/bash charlie
echo "charlie:charlie123!" | chpasswd
chage -d 0 charlie

echo "Utilisateurs créés et mots de passe configurés"


# 3. AJOUT D'ALICE DANS LE GROUPE SECONDAIRE

usermod -aG ops alice
echo "Alice a été ajoutée au groupe ops"


# 4. CREATION ET DROITS DU DOSSIER
mkdir -p /opt/devproject

# On donne le dossier à root (propriétaire) et devteam (groupe)
chown root:devteam /opt/devproject

# Droits : Tout pour root (7), Tout pour le groupe (7), rien pour les autres (0)
chmod 770 /opt/devproject

echo "Dossier /opt/devproject configuré"


# 5. VERIFICATIONS
echo "--- VERIFICATIONS ---"
id alice
id bob
id charlie
ls -ld /opt/devproject

echo "--- FIN DU SCRIPT ---"
