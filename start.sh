# Funzione per controllare la connessione a Internet
check_internet_connection() {
wget -q --spider http://google.com

if [ $? -eq -0 ]; then
    return 0  # Connessione Internet presente
else
    return 1  # Connessione Internet assente
fi
}

if [ -e "/boot/clair/boot_network_log.txt" ]; then

    if [ -e "/boot/clair/boot_log.txt" ]; then

        if [-e "/boot/clair/boot_node_red_log.txt"]; then
            #start ordinario
            echo "starting the rpi..."
        else
            echo "booting Node-RED..."
            sudo chmod +rwx /boot/clair/boot_node_red.sh
            log_file="boot_node_red_log.txt"
            sudo /boot/clair/boot_node_red.sh > "/boot/clair/${log_file}"
        fi
        
    else
                

        # Numero massimo di ripetizioni
        max_repetitions=60
        repetitions=0

        while [ $repetitions -le -$max_repetitions ]; do
            # Controlla la connessione a Internet
            check_internet_connection

            if [ $? -eq -1 ]; then
                # Connessione Internet assente, attendi 1 secondo
                echo "connessione assente, tentativo n°$repetitions..."
                sleep 1
            fi

            repetitions=$((repetitions + 1))
        done

        if [ $repetitions -eq -$max_repetitions ]; then
            echo "Connessione Internet assente dopo $max_repetitions tentativi. Impossibile eseguire lo script."
        else
            #secondo start, boot con la connessione
            echo "booting clair apps..."
            sudo chmod +rwx /boot/clair/boot.sh
            log_file="boot_log.txt"
            sudo /boot/clair/boot.sh > "/boot/clair/${log_file}"
        fi
        
        
    fi
else
    #boot iniziale con creazione del file di log
    echo "booting network..."
    sudo chmod +rwx /boot/clair/boot_network.sh
    network_log_file="boot_network_log.txt"
    sudo /boot/clair/boot_network.sh > "/boot/clair/${network_log_file}"
fi