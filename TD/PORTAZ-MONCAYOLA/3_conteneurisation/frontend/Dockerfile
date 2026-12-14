# Image de base : nginx, un serveur web
FROM nginx:latest

# On copie nos fichiers dans le dossier que nginx sert par défaut
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# nginx écoute sur le port 80 dans le conteneur
EXPOSE 80

# Pour build le conteneur : docker build . -t mon-frontend
# Pour exécuter le conteneur : docker run -p 8080:80 mon-frontend 