#!/bin/bash

#installazione di Nodejs

#curl -ssL https://deb.nodesource.com/setup_14.x -o nodesource_setup.sh 
#sudo chmod +x  nodesource_setup.sh
#sudo bash nodesource_setup.sh

echo "-------------------------------scheduling in home>aureliopi>clair---------------------------------------"
#creo la cartella clair dove metterci i nostri dati (full access) 

sudo mkdir -m a=rwx /home/clair12/clair  
sudo cp -r  /boot/clair/scheduling /home/clair12/clair 

echo "------------------------------------------install Node----------------------------------------------------"
yes | curl -sL  https://deb.nodesource.com/setup_18.x | sudo bash -
yes | sudo apt-get install nodejs
yes | sudo apt install npm
yes | sudo npm install -g n
yes | sudo n latest

sudo apt update
sudo apt upgrade

echo "-------------------------------------install Node-RED ----------------------------------------------------"
#installazione di Node-RED
#echo "y" | bash <(curl -sL  https://raw.githubusercontent.com/node-red/linux-installers/master/deb/update-nodejs-and-nodered)
sudo -u clair12 bash -c 'yes | bash <(curl -sL https://raw.githubusercontent.com/node-red/linux-installers/master/deb/update-nodejs-and-nodered) && sudo reboot'
