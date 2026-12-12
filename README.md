# site-deploy   
Example docker based deployment of a static site with TLS (Let's Encrypt) encryption and daily content updates via git.
  
>Features   
- Certbot/Cron: Create a container to generate of LetsEncrypt certificates with certbot. This includes automatic cert renewal via Cron  
- Cron/Git: Git pull of frontend files into local host, once a day to update mysite.com  
- Web: Docker deployed container using Nginx with reverse proxy to an encrypted site  
- Bash Shell: Shell scripts to automate builds and running of dependencies for deployment  
  
### Steps:  
>site_deploy.sh  
  
|Step|Process|
|----|-------|
|1.|Docker: Volume 'certs' is created- This is the mounted persistent volume that we will hold our LetsEncrypt certificates.|
|2a.|Docker compose: Build and run the 'web' container. This will house our frontend files. Mounted volumes: conf.d/ folder for Nginx conf files, 'certs' for LetsEncrypt certs.
|2b.|Docker compose: Build and run 'certbot_renew' container. Mounted volumes: 'certs' for letsencrypt certs. Cron script for renewal of certbot certs.|
|3.|Docker: Execute shell script to generate LetsEncrypt certificates inside 'web' container.|
|4.|Docker/Bash: Copy Nginx conf folder into 'web' container. Reload Nginx to enable use of .conf files.|
|5.|Bash: Copies Git pull cron file to the cron directory on the local machine.|
|6.|Cron: Ensure that crond process is started.|
  
### Prerequisites prior to deployment: 
>Required files
- Add or git clone site static files to the mysite directory  
>Required packages
- Bash
- Nginx
- Crontab
- Docker
- Certbot
  
### Production considerations:
>These considerations should be made if deployed in production
- Modifications of nginx conf.d/ directory should be added to .gitignore
- certs volume (created by site-deploy.sh) should be added to .gitignore
  
### Placeholders:
>The following placeholders should be replaced as directed  
- user/ = directory of your user name
- mysite/ = directory of your site name
- mysite.com = your website domain
- my@email.com = your email address
  
### Optional commands:
- From site-deploy.sh: Ensure crond is started with systemctl whenever site-deploy.sh is run.
- From git-renew.cron: Git commits to sync with remote repository.
  
### To use:
>Clone this git repo to your folder  
```
cd ..
mkdir site_deploy  
cd site_deploy  
git init  
git clone site_deploy.git  
bash site-deploy.sh  
```
### Features:  
- Bash Shell Scripting  
- Docker/Docker compose  
- Cron  
- Letsencrypt/Certbot   
- Nginx webserver  
  
### Dependencies:  
|Directory|Dependencies|  
|---------|------------|   
|mysite|mysite.com|  
|site-deploy|docker-compose.yml, site-deploy.sh, git-renew.cron, web/|  
  
### Tree:  
```
site-deploy/
├── docker-compose.yml
├── git-renew.cron
├── site-deploy.sh              # entry point
├── .gitignore
├── LICENSE
├── README.md
└── web/
    ├── certgen.sh
    ├── conf.d/
    │   └── mysite.com.conf
    └── Dockerfile
```

