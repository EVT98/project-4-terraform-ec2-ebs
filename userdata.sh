#!/bin/bash
yum update -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd
echo "Ce site web a été crée avec l'aide Terraform. Il est hosté sur AWS et un EBS volume y a été attaché" > /var/www/html/index.html