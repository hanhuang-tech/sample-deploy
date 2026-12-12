#!/bin/bash
certbot certonly --webroot \
--non-interactive \
--agree-tos \
--no-eff-email \
--cert-name sample.tech \
-m user@sample.tech \
-w /usr/webserver/ \
-d sample.tech \
-d clothingsite.sample.tech

