#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

echo "<center><h1>This is Matts instance that is successfully running the 
Apache Webserver!</h1></center>" >  /var/www/html/index.html