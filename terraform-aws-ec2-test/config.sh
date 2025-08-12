#!/bin/bash

###############################################
# Author: Sarasawthi
# Version: V1
# Purpose: installation of
    # kubectl
################################################

# kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo chmod +x kubectl
sudo mv kubectl /usr/local/bin/kubectl

sudo apt update
sudo apt install openjdk-21-jdk
java -version
 


