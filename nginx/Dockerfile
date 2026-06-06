FROM nginx:1.31.1-alpine

WORKDIR /usr/share/nginx/html

RUN chown -R nginx:nginx \
    /var/cache/nginx \
    /var/run \
    /etc/nginx \
    /usr/share/nginx/html

COPY app-nginx.conf /etc/nginx/conf.d/

COPY --chown=nginx:nginx app/ /usr/share/nginx/html/

RUN touch /run/nginx.pid && \
    chown nginx:nginx /run/nginx.pid

USER nginx