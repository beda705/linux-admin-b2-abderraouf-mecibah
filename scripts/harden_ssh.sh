#!/bin/bash
#===============================================================================
# Script      : harden_ssh.sh
# Auteur      : Abderraouf MECIBAH
# Date        : 2026-06-18
# Desc        : Durcissement de la configuration SSH (sshd_config)
#===============================================================================

# --- VERIFICATION ROOT ---
if [ "$EUID" -ne 0 ]; then
    echo "[ERREUR] Ce script doit être lancé en tant que root." >&2
    exit 1
fi

echo "--- DÉBUT DU SCRIPT ---"

SSHD_CONFIG="/etc/ssh/sshd_config"
SAUVEGARDES="/etc/ssh/sshd_config.bak"

# 1. Création de la sauvegarde automatique
cp "$SSHD_CONFIG" "$SAUVEGARDES"
echo "[SUCCÈS] Sauvegarde créée dans $SAUVEGARDES"

# 2. Modification des paramètres de sécurité avec sed
# On cherche le paramètre et on le remplace par la bonne valeur sécurisée

# Interdire la connexion root
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' "$SSHD_CONFIG"

# Interdire les mots de passe (connexion par clé obligatoire)
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' "$SSHD_CONFIG"

# Autoriser l'authentification par clé publique
sed -i 's/^#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' "$SSHD_CONFIG"

# Nombre maximum de tentatives de connexion fixé à 3
sed -i 's/^#\?MaxAuthTries.*/MaxAuthTries 3/' "$SSHD_CONFIG"

echo "[SUCCÈS] Directives de sécurité appliquées dans sshd_config."

# 3. Validation de la syntaxe du fichier modifié
echo "Vérification de la syntaxe avec sshd -t..."
if sshd -t; then
    echo "[SUCCÈS] La syntaxe du fichier de configuration est valide !"
    echo "--------------------------------------------------------"
    echo "ATTENTION : Le script n'a pas redémarré le service SSH."
    echo "Veuillez relancer manuellement via : sudo systemctl restart ssh"
    echo "--------------------------------------------------------"
else
    echo "[ERREUR] Syntaxe invalide détectée ! Restauration de la sauvegarde..."
    cp "$SAUVEGARDES" "$SSHD_CONFIG"
    exit 2
fi

echo "--- FIN DU SCRIPT ---"
