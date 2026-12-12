#!/bin/sh
#certbot renew
docker volume create certs
echo "certs volume created"
#orchestrate containers
docker-compose up -d
#generate certbot certificate
docker exec -it sample_deploy-web-1 /bin/sh /scripts/certgen.sh
#copy into container new conf files using https
docker cp web/conf/ sample_deploy-web-1:/etc/webserver/
docker exec -it sample_deploy-web-1 webserver -s reload
#cron tab for host machine to git pull
cp git-local.cron /var/spool/cron/root
#start cron
systemctl start crond
touch /home/user/cron.log
