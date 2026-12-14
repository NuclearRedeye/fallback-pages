FROM nginx:1.31.11-alpine-slim@sha256:16e1ee2677b0d3bd86f318c5d92e53e77fd84ee60a51313f712b805367059865

COPY config/nginx.conf /etc/nginx/nginx.conf
COPY pages/ /srv/pages/

USER 101
EXPOSE 8080

# Skip the image's entrypoint scripts; they edit config we own and expect root.
ENTRYPOINT ["nginx", "-g", "daemon off;"]
CMD []
