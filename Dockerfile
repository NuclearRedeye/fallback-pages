FROM nginx:1.31.11-alpine-slim

COPY config/nginx.conf /etc/nginx/nginx.conf
COPY pages/ /srv/pages/

USER 101
EXPOSE 8080

# Skip the image's entrypoint scripts; they edit config we own and expect root.
ENTRYPOINT ["nginx", "-g", "daemon off;"]
CMD []
