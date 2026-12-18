FROM nginx:alpine
COPY index.html verificacion.html /usr/share/nginx/html/
EXPOSE 80