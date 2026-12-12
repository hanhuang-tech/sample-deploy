# sample-deploy   
Deploys the encrypted hht site using Docker orchestration of mounted Certbot, Shell scripts and a webserver of your choice. Automatic pull of source code from Github and renewal of TLS certificates using Cron.
  
>Features    
- Certbot/Cron: Create a continer to generate of Letsencrypt certificates with certbot, includes automatic cert renewal via cron  
- Cron/Git: Git pull of frontend files into local, once a day from Github  
- Web: Container using Webserver with reverse proxy to encrypted site sample.tech  
- Stream editor: API Get from meta-data of origin and setting of html via environment variables     
- Bash Shell: Scripts to automate builds and running of dependencies for deployment  
  
### Placeholder considerations:
The following placeholders has been used in this repository.
You will need to replace these to their respective usage based on deployment requirements.
- /home/user = /home/[your_username]
- sample.tech = [your_website].tech
- sample_deploy.sh = [your_website]_deploy.sh
- samplesite = [your_website]  
- conf/ = placeholder website directory for webserver
- Webserver | webserver = your choice of webserver
  
### Steps:  
>sample_deploy.sh  
  
|Step|Process|
|----|-------|
|1.|Docker: Volume 'certs' is created- Mounted persistent volume that we will hold Letsencrypt certificates.|
|2a.|Docker compose: Build and run the 'web' container. This will house our frontend files. Mounted volumes: conf/ folder for Webserver conf files, 'certs' for letsencrypt certs. Ports opened>
|2b.|Docker compose: Build and run 'certbot_renew' container. Mounted volumes: 'certs' for letsencrypt certs. Cron script for renewal of certbot certs.|
|3.|Docker: Execute shell script to generate letsencrypt certificates inside 'web' container.|
|4.|Docker/Bash: Copy Webserver conf folder into 'web' container. Reload Webserver to enable use of .conf files.|
|5.|Stream editor/Bash: API Get on meta-data of instance and stream edit environmental variables within .html files. Frontend files will need to be cloned into local ahead of time.|
|6.|Bash: Copies Git pull cron file to local cron directory.|
|7.|Cron: Start crond process.|
  
### Set-up:
>Prerequisite: samplesite from git@github.com:hanhuang-tech/samplesite.git  
```
mkdir samplesite  
cd samplesite  
git init  
git clone git@github.com:hanhuang-tech/samplesite.git  

```
### To use:
>sample_deploy from git@github.com:hanhuang-tech/sample_deploy.git
```
cd ..
mkdir sample_deploy  
cd sample_deploy  
git init  
git clone git@github.com:hanhuang-tech/sample_deploy.git  
bash sample-deploy.sh  
```
### Features:  
- Bash Shell Scripting  
- Docker/Docker compose  
- Cron  
- Letsencrypt/Certbot   
- Webserver  
  
### Dependencies:  
|Directory|Dependencies|  
|---------|------------|   
|samplesite|sample.tech|  
|sample-deploy|docker-compose.yml, sample-deploy.sh, git-local.cron, web/|  
  
### Tree:  
```
├── samplesite  
│   ├── sample.tech
│   └── README.md
└── sample-deploy
    ├── docker-compose.yml
    ├── git-local.cron
    ├── sample-deploy.sh
    ├── LICENSE
    ├── README.md
    └── web
        ├── certgen.sh
        ├── conf
        │   └── sample.tech.conf
        └── Dockerfile
```

