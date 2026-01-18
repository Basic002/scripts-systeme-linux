#!/bin/bash

# Fonction pour afficher le menu
show_menu() {
    echo "Choisissez une statistique :"
    echo "1. Nombre de connexions dans la journée de l'utilisateur."
    echo "2. Nombre de différentes machines utilisées par l'utilisateur."
    echo "3. Nombre d'adresses IP différentes utilisées par l'utilisateur et les adresses IP."
    echo "4. Quitter le script"
}

# Initialisation des variables avec les arguments
nom=$1
date_d=$2
nom_fich=$3
fich_log="connexion.log"

# Vérification du nombre d'arguments
if [ $# -lt 2 ] || [ $# -gt 3 ]; then
    echo "Il faut donner entre 2 et 3 paramètres."
    echo "Usage: $0 <utilisateur> <date> [fichier_log]"
    exit 1
fi

# Si un fichier log personnalisé est donné, l'utiliser
if [ -n "$nom_fich" ]; then
    fich_log="$nom_fich"
fi

# Vérifier si le fichier de log existe
if [ ! -f "$fich_log" ]; then
    echo "Le fichier de log '$fich_log' n'existe pas."
    exit 2
fi

# Afficher le menu tant que l'utilisateur ne choisit pas de quitter
while true; do
    echo " "
    show_menu
    echo " "
    read -p "Faites votre choix [1-4]: " choix

    # Les différents choix
    case $choix in
        1)
	    clear
            # Afficher le nombre de connexions dans la journée
            connexions=$(grep "$nom" "$fich_log" | grep "$date_d" | awk -F';' '{print $4}' | cut -d' ' -f2 | cut -d: -f1)
            if [ -z "$connexions" ]; then
                echo "Aucune connexion trouvée pour l'utilisateur '$nom' le '$date_d'."
                continue
            fi
            echo "Nombre de connexions par heure pour l'utilisateur '$nom' le '$date_d' :"
            for H in {00..23}; do
                COUNT=$(echo "$connexions" | grep -c "^$H")
                echo "$H:00 - $H:59 : $COUNT connexions"
            done
            total_connexion=$(echo "$connexions" | wc -l)
            echo "Le nombre total de connexions dans la journée de '$nom' est de $total_connexion."
            ;;

        2)
	    clear
            # Afficher le nombre de différentes machines utilisées par l'utilisateur
            machines=$(grep "$nom" "$fich_log" | grep "$date_d" | awk -F';' '{print $3}' | sort | uniq)
            nb_machines=$(echo "$machines" | wc -l)
            echo "Le nombre de machines utilisées par l'utilisateur '$nom' le '$date_d' est de $nb_machines."
            echo "Les machines utilisées sont :"
            echo "$machines"
            ;;

        3)
	    clear
            # Afficher le nombre d'adresses IP différentes utilisées par l'utilisateur et les adresses IP
            ips=$(grep "$nom" "$fich_log" | grep "$date_d" | awk -F';' '{print $1}' | sort | uniq)
            nb_ips=$(echo "$ips" | wc -l)
            echo "Le nombre d'adresses IP utilisées par l'utilisateur '$nom' le '$date_d' est de $nb_ips."
            echo "Les adresses IP sont :"
            echo "$ips"
            ;;

        4)
	    echo " "
            # Quitter le script
            echo "Au revoir !"
            break
            ;;

        *)
            # Si l'utilisateur fait un choix invalide
            echo "Choix invalide, veuillez entrer un chiffre entre 1 et 4."
            ;;
    esac
done


