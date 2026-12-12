#!/bin/sh
#certbot renew
docker volume create certs
echo "certs volume created"
#orchestrate containers
docker compose up -d
#generate certbot certificate
docker exec -it site-deploy-web-1 /bin/sh /scripts/certgen.sh
#copy into container new conf files using https
docker cp web/conf.d/ site-deploy-web-1:/etc/nginx/
docker exec -it site-deploy-web-1 webserver -s reload
#cron tab for host machine to git pull
cp git-renew.cron /var/spool/cron/root
#create cron.log file
touch /home/user/cron.log
#ensure cron is started when shell deployment is run (optional).
#systemctl start crond
