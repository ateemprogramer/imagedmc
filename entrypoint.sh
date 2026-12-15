#!/bin/bash
cd /home/container

# Replace internal variables with applied startup commands
INTERNAL_IP=$(ip route get 1 | awk '{print $NF;exit}')
MODIFIED_STARTUP=$(echo -e ${STARTUP} | sed -e 's/{{/${/g' -e 's/}}/}/g')
printf "\n%s\n" "----------------------"
printf "%s\n" "Running Updated Startup Command: ${MODIFIED_STARTUP}"
printf "%s\n" "----------------------"

# Run the startup command
eval ${MODIFIED_STARTUP}
