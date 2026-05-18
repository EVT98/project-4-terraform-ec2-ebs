# Déploiement d’une instance EC2 avec volume EBS sur AWS via Terraform

Ce projet a pour objectif de déployer automatiquement une infrastructure simple sur AWS à l’aide de Terraform.

L’infrastructure provisionne une instance EC2 Amazon Linux 2023, installe un serveur web Apache via un script `user_data`, crée un volume EBS supplémentaire et l’attache à l’instance EC2.

## Objectif du projet

Ce projet permet de mettre en pratique les bases de l’Infrastructure as Code avec Terraform sur AWS.

Il couvre notamment :

- la configuration du provider AWS ;
- l’utilisation de variables Terraform ;
- la récupération dynamique d’une AMI Amazon Linux 2023 ;
- la création d’une instance EC2 ;
- la génération d’une paire de clés SSH ;
- la création d’un Security Group ;
- l’installation automatique d’Apache via `user_data` ;
- la création et l’attachement d’un volume EBS ;
- l’affichage des informations de connexion via des outputs Terraform.

## Architecture déployée

L’infrastructure contient les ressources suivantes :

- Une instance EC2 Amazon Linux 2023
- Un Security Group autorisant le trafic HTTP sur le port 80
- Une paire de clés SSH générée par Terraform
- Un fichier `.pem` créé localement pour la connexion SSH
- Un volume EBS de 4 Go
- Une association du volume EBS à l’instance EC2
- Un script `user_data` pour installer et démarrer Apache
- Des outputs affichant l’adresse IP publique, le DNS public et la commande SSH

## Fonctionnement

Terraform récupère automatiquement la dernière AMI Amazon Linux 2023 disponible grâce à un data source.

Une instance EC2 de type `t2.micro` est ensuite créée dans la région `eu-west-3` et dans l’Availability Zone `eu-west-3a`.

Au démarrage de l’instance, le script `userdata.sh` est exécuté.  
Il met à jour le système, installe Apache, démarre le service HTTPD et crée une page web simple dans `/var/www/html/index.html`.

Un volume EBS de 4 Go est également créé dans la même Availability Zone que l’instance, puis attaché à celle-ci via le device `/dev/sdh`.

## Schéma simplifié

```text
Internet
   |
   v
Security Group HTTP:80
   |
   v
EC2 Instance
   |
   v
Apache Web Server

EBS Volume 4 Go
   |
   v
Attached to EC2