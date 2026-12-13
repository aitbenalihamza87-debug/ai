# Image du site Ait Tamnat : Nginx + le dossier public/.
#   docker build -t ait-tamnat .
#   docker run -d --name ait-tamnat --restart unless-stopped -p 8080:8080 ait-tamnat
# Le conteneur sert le site en HTTP sur le port 8080 ; mettre un proxy HTTPS devant (voir HEBERGEMENT.md).
# Branche stable : chaque reconstruction de l'image récupère les derniers correctifs de sécurité.
FROM nginx:stable-alpine
COPY hebergement/nginx/securite.conf /etc/nginx/snippets/ait-tamnat-securite.conf
COPY hebergement/docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/
EXPOSE 8080
