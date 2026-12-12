#!/bin/bash
certbot certonly --webroot \
--non-interactive \
--agree-tos \
--no-eff-email \
--cert-name mysite.com \
-m my@email.com \
-w /usr/share/nginx/html/ \
-d mysite.com \
