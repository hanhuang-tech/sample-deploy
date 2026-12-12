# site-deploy   
A Docker based deployment of a static site with TLS (Let's Encrypt) encryption and daily content updates via git.
  
### Features:
- Certbot/Cron: Create a container to generate of LetsEncrypt certificates with certbot. This includes automatic cert renewal via Cron  
- Cron/Git: Git pull of frontend files into local host, once a day to update content on mysite.com  
- Web: Docker deployed container using Nginx with reverse proxy to an encrypted site  
- Bash Shell: Shell scripts to automate builds and running of dependencies for deployment  
  
### Steps:  
>site_deploy.sh as main entrypoint  
  
|Step|Process|
|----|-------|
|1.|Docker creates a persistent volume to hold our LetsEncrypt certificates.|
|2.|Docker compose will mount the site static files inside Nginx directory and the certs volume from step 1.|
|3.|LetsEncrypt certificates are generated inside the 'web' container.|
|4.|Nginx conf files are copied into the 'web' container and run.|
|5.|Copies the cron file onto the local machine that updates content via git and renews the certificate.|
  
>[!Tip]
>Additional options:
- From site-deploy.sh: Ensure crond is started with systemctl whenever site-deploy.sh is run.
- From git-renew.cron: Git commits to sync with remote repository.
  
### Prerequisites prior to deployment: 
>Required files
- Add or git clone site static files to the mysite directory  
>Required Packages
```
Bash
Nginx
Crontab
Docker
Certbot
```
  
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
  
### To use:
>Clone this git repo to your folder  
```
cd ..
mkdir site-deploy  
cd site-deploy  
git init  
git clone [this repository]
bash site-deploy.sh  
```
  
### Dependencies:  
|Directory|Description|Dependencies|  
|---------|-----------|------------|  
|mysite|Site Files|mysite.com|  
|site-deploy|Deployment Files|docker-compose.yml, site-deploy.sh, git-renew.cron, web/|  
  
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

