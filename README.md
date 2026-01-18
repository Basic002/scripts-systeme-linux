# Outils d'Administration Système Linux (Bash) 🐧

Ce dépôt contient deux scripts développés dans le cadre de ma formation (SAE) pour automatiser la surveillance et l'analyse des connexions utilisateurs sur un serveur Linux.

## 📂 Contenu du dépôt

### 1. Monitor (monitor.sh)
Un script de journalisation automatique.
* **Fonction :** Vérifie si le fichier de log existe, sinon le crée. Enregistre l'IP, l'utilisateur, le nom de la machine et la date actuelle.
* **Usage :** Idéal pour être exécuté via une tâche planifiée (Cron) ou au démarrage de session (.bashrc).

### 2. Log Analyzer (analyzer.sh)
Un outil en ligne de commande (CLI) pour analyser les données récoltées.
* **Fonctionnalités :**
  * Affichage des connexions par heure pour un utilisateur donné.
  * Listing des machines utilisées.
  * Filtrage des adresses IP uniques.
* **Technos :** Utilisation avancée de `grep`, `awk`, `cut` et des boucles `while/case`.

## 🚀 Comment lancer les scripts

```bash
# Rendre les scripts exécutables
chmod +x monitor.sh analyzer.sh

# Lancer le moniteur (simulation de connexion)
./monitor.sh

# Lancer l'analyseur (exemple)
./analyzer.sh <utilisateur> <date>