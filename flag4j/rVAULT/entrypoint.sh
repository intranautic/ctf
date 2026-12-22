#!/bin/bash

mkdir -p /var/www/html/
cat <<EOF > /var/www/html/index.html
<h1>rVAULT</h1>
<p>Welcome to <strong>rVAULT</strong>, the all-in-one solution for password management</p>
<p>Connection: <strong>$(hostname -i):1099</strong></p>
EOF

cat <<EOF > /etc/nginx/nginx.conf
worker_processes  auto;

events {
    worker_connections 1024;
}

http {
    server {
        listen 80;
        listen [::]:80;
        server_name _;

        location / {
            root /var/www/html;
            index index.html;
        }
    }
}
EOF

nginx -g 'daemon off;' &
java -jar /app/rVAULT_server.jar