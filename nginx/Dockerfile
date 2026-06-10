# Let's use official nginx alpine image instead of re-inventing the wheel
FROM nginx:1.31.1-alpine

# Be explicit about what the working dir is.
WORKDIR /usr/share/nginx/html

# Fix permissions so nginx can run as non root.
RUN chown -R nginx:nginx \
    /var/cache/nginx \
    /var/run \
    /etc/nginx \
    /usr/share/nginx/html

# Remove any default html files from /usr/share/nginx/html
RUN rm -rf /usr/share/nginx/html/*.html

# Copy a default nginx conf for static files.
COPY app-nginx.conf /etc/nginx/conf.d/

# Make sure the nginx user is the owner of files of the nginx root.
COPY --chown=nginx:nginx ./app /usr/share/nginx/html/

# Fix permissions for the nginx user on the process id file.
RUN touch /run/nginx.pid && \
    chown nginx:nginx /run/nginx.pid

USER nginx

CMD ["nginx", "-g", "daemon off;"]