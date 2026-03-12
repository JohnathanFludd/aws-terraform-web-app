#!/bin/bash


#System Update

yum update -y


#Install Nginx

amazon-linux-extras install nginx1 -y


#Start Nginx

systemctl start nginx


#Enable Nginx on Startup

systemctl enable nginx