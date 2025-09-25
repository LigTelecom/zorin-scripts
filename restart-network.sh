#!/usr/bin/bash

DOWN_SEC="${2:-5}"

get_network_interface() {
  network_interface=$(nmcli device status | grep -i '\bconectado' | awk '{print $1}')
  echo "$network_interface"
}

interface=$(get_network_interface)
echo "$(date '+%F %T') -> desconectando $interface"
nmcli device disconnect "$interface"
sleep "$DOWN_SEC"
echo "$(date '+%F %T') -> reconectando $interface"
nmcli device connect "$interface"


# cron = 0 * * * * /caminho/para/restart-network.sh