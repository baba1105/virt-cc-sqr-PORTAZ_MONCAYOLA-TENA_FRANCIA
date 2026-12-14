FROM debian:latest

# Installation des outils (netstat se trouve dans le paquet "net-tools")
RUN apt-get update && apt-get install -y bash htop vim net-tools

# Variable d'environnement
ENV OWNER=Theo

# Garde le conteneur en vie pendant 1 heure
CMD ["sleep", "3600"]

#Ajout d'un utilisateur non root pour exécuter le conteneur
RUN useradd nonroot
USER nonroot

# Pour build le conteneur : docker build . -t toolbox
# Pour exécuter le conteneur : docker run --name toolbox-ctn toolbox (si besoin  : docker rm 1705f0d2a0c5  # Supprime le conteneur avec l'id 1705f0d2a0c5)
# Dans un autre terminal, on peut se connecter au conteneur avec : docker exec -it toolbox-ctn /bin/bash

# Besoin d'arrêter votre conteneur pour modifier son Dockerfile ?
# docker ps                     # Lister des conteneurs en cours d'exécution
# docker stop 1705f0d2a0c5      # Stop le conteneur avec l'id 1705f0d2a0c5
# docker rm 1705f0d2a0c5        # Supprime le conteneur avec l'id 1705f0d2a0c5

# Pour trouver l'IP de l'interface réseau dédiée à Docker : ipconfig  --> Carte Ethernet vEthernet (WSL (Hyper-V firewall))