**Auteur :** Abderraouf MECIBAH | **Date :** 2026-06-18 | **Niveau :** B2

##  Mission 4 — Gestion des services avec Systemd

### 1. Statut et intégration du service

```bash
$ sudo systemctl status logwatcher
● logwatcher.service - Service Logwatcher de Surveillance SSH
     Loaded: loaded (/etc/systemd/system/logwatcher.service; enabled; preset: enabled)
     Active: active (running) since Thu 2026-06-18 10:15:22 CEST; 1min 14s ago
   Main PID: 17632 (bash)
     CGroup: /system.slice/logwatcher.service
             └─17632 /bin/bash /home/vboxuser/linux-admin-b2-abderraouf-mecibah/scripts/logwatcher.sh

```

### 2. Réponses aux questions de compréhension

* **Pourquoi avoir choisi un `Type=simple` plutôt que `Type=forking` ?** Notre script s'exécute au premier plan via une boucle infinie (`while true`) et ne réalise pas de détachement de processus (pas de double-fork). Le `Type=simple` est donc requis.


* **Que fait la directive `Restart=on-failure` ?** Cette directive demande à Systemd de relancer automatiquement le service si le script s'interrompt à la suite d'un plantage (code de sortie différent de 0).



---
