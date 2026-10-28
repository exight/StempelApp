# Verwende das offizielle, leichtgewichtige Nginx-Alpine-Image als Basis
FROM nginx:alpine

# Spiele Sicherheitsupdates der Alpine-Pakete ein, auch wenn das Basis-Image noch nicht neu gebaut ist
RUN apk upgrade --no-cache

# Kopiere die index.html in das Standard-Web-Verzeichnis von Nginx
COPY index.html /usr/share/nginx/html/index.html

# Exponiere Port 80 für den Web-Traffic
EXPOSE 80

# Starte Nginx im Vordergrund
CMD ["nginx", "-g", "daemon off;"]
