# Doodle District - static site Dockerfile
FROM nginx:1.27-alpine

# Copy site files to the default nginx document root
COPY . /usr/share/nginx/html

# Cache policy: vendor files are immutable and get a long cache; other files get a short cache
RUN printf 'server {\n\
    listen 80;\n\
    server_name _;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
    gzip on;\n\
    gzip_types text/plain text/css application/javascript application/json image/svg+xml;\n\
    location /vendor/ {\n\
        expires 30d;\n\
        add_header Cache-Control "public, immutable";\n\
    }\n\
    location / {\n\
        try_files $uri $uri/ /index.html;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80
