#!/bin/bash

set -x 

#echo -e "[all]\nec2-user@${1}" > ~/cicd-project/inventory.ini

# Arguments are the public IPs passed from Terraform
IP_ADDRESSES=("$@")

# File path for the inventory file
INVENTORY_FILE=~/cicd-project/inventory.ini

# Check if the inventory file exists
if [ -f "$INVENTORY_FILE" ]; then
  echo "Inventory file exists. Overwriting..."
else
  echo "Inventory file does not exist. Creating..."
fi

# Start the inventory file
echo -e "[all]" > $INVENTORY_FILE

# Add each IP address to the inventory file
for IP in "${IP_ADDRESSES[@]}"; do
  echo "ec2-user@$IP" >> $INVENTORY_FILE
done

echo "Inventory file updated at $INVENTORY_FILE"

sleep 20

