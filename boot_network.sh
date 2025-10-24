#!/bin/bash

#file che parte al primo avvio del raspberry
echo "-----------------------------------------BOOT ONGOING-----------------------------------------------------"

echo "-----------------------------------------setup Wi-Fi------------------------------------------------------"
#aggiungere una rete wifi così da poter fare verifiche in locale sovrascrivendo il file iniziale
sudo echo "
ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=netdev
update_config=1

network={
        ssid=\"FW_HOMONET_2G\"
        psk=\"mirabiliaquero\"
        scan_ssid=1
}" > /etc/wpa_supplicant/wpa_supplicant.conf

#qua ci andrà la parte della sim perchè da lì in poi ci sarà bisogno di internet

#dà il tempo di connettersi
sleep 5

sudo service networking restart

#abilita l'I2C
sudo raspi-config nonint do_i2c 0
# Abilita l'UART
sudo raspi-config nonint do_serial 0

sleep 2

echo "------------------------------------------setup SSH-------------------------------------------------------"
#attivare l'ssh
sudo rm -f /etc/ssh/sshd_not_to_be_run
sudo systemctl enable ssh

#avviare l'ssh
sudo systemctl start ssh

reboot now