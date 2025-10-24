#!/bin/bash

echo "-----------------------------------install Node-RED packages---------------------------------------------"

sudo npm install -g --unsafe-perm node-red-dashboard
sudo npm install -g --unsafe-perm node-red-node-mysql
sudo npm install -g --unsafe-perm node-red-node-pi-gpio

sleep 2

#far partire Node-RED all'accensione
sudo systemctl enable nodered.service

echo "-----------------------------------sostituire i flussi node red-----------------------------------------"
sudo cp /boot/clair/configuration/flows.json /home/clair12/.node-red/flows.json

echo "------------------------------------------start Node-RED------------------------------------------------"
#lo fa partire con più memoria
node-red-pi --max-old-space-size=256


#reboot now