#!/usr/bin/bash

###########################################################################################
# Script to display hardware information
###########################################################################################
if command -v lscpu >/dev/null 2>&1; then
lscpu_result=$(lscpu)
architecture=$(echo "$lscpu_result" | grep "Architecture" | awk -F: '{print $2}' | xargs)
cpu_model=$(echo "$lscpu_result" | grep "Model name" | awk -F: '{print $2}' | xargs)
byte_order=$(echo "$lscpu_result" | grep "Byte Order" | awk -F: '{print $2}' | xargs)

mapfile -t caches <<< "$cache_list"

echo "CPU Architecture: $architecture"
echo "CPU Model: $cpu_model"
echo "Byte Order: $byte_order"
echo "Cache List:"
echo "$lscpu_result" |
    awk -F: '/L1d cache|L1i cache|L2 cache|L3 cache/ {
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", $1)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", $2)
        print " - " $1 ": " $2
    }'
else
    echo "lscpu command is not available. Please install the util-linux package."
    exit 1
fi
###########################################################################################
