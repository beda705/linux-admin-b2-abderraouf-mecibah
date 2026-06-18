#!/bin/bash
#===============================================================================
# Script      : logwatcher.sh
# Auteur      :	Abderraouf Mecibah
# Date        : 18 Juin 2026
# Desc        : Compte les tentatives de connexions SSH ratées toutes les 30s
#===============================================================================

echo "--- DEBUT DU SCRIPT LOGWATCHER ---"

# On crée le dossier pour notre fichier de log
mkdir -p /var/log/logwatcher

# On compte combien de fois "Failed" est écrit au total dans le fichier au début
ANCIEN_TOTAL=$(grep -c "Failed" /var/log/auth.log)

# Boucle infinie
while true; do
    # On attend 30 secondes
    sleep 30

    # On compte le nouveau total de "Failed"
    NOUVEAU_TOTAL=$(grep -c "Failed" /var/log/auth.log)

    # On calcule la différence (le nombre de nouvelles attaques)
    NOUVELLES_ATTAQUES=$((NOUVEAU_TOTAL - ANCIEN_TOTAL))

    # Si le résultat est plus grand que 0, il y a eu des échecs 
    if [ "$NOUVELLES_ATTAQUES" -gt 0 ]; then
        
        # On récupère l'heure et la date
        DATE_ACTUELLE=$(date "+%Y-%m-%d %H:%M:%S")

        # 1. On affiche le message dans le terminal (pour Systemd/journalctl)
        echo "[LOGWATCHER] $NOUVELLES_ATTAQUES tentative(s) SSH échouée(s) détectée(s)."

        # Si c'est supérieur à 5, on met une alerte 
        if [ "$NOUVELLES_ATTAQUES" -gt 5 ]; then
            echo "[LOGWATCHER] [ALERTE] Pic d'activité suspect : $NOUVELLES_ATTAQUES tentatives !"
        fi

        # 2. On écrit la même chose dans notre propre fichier de log
        echo "$DATE_ACTUELLE - Tentatives: $NOUVELLES_ATTAQUES" >> /var/log/logwatcher/activity.log
    fi

    # On remplace l'ancien total par le nouveau pour le prochain tour
    ANCIEN_TOTAL=$NOUVEAU_TOTAL
done

echo "--- FIN DU SCRIPT LOGWATCHER ---"
