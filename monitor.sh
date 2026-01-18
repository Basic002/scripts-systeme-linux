#!/bin/bash

#On vérifie si le fichier connexion.log existe ou non
if [ -e connexion.log ] ; then
	echo "Le fichier connexion.log est déjà existant."
	#S'il existe on écrit directement dedans
	echo -e $(hostname -I)";"$(whoami)";"$(hostname)";"$(date +"%d-%m-%y %H:%M:%S") >>connexion.log
else
	echo "Création du fichier..."
	#Sinon on le créé et après on écrit dedans
	touch connexion.log
	echo -e $(hostname -I)";"$(whoami)";"$(hostname)";"$(date +"%d-%m-%y %H:%M:%S") >>connexion.log
fi

