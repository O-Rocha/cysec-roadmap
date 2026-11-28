#!/usr/bin/bash

###########################################################################################
# Script to display CPU information
###########################################################################################
if command -v lscpu >/dev/null 2>&1; then
lscpu_result=$(lscpu)
architecture=$(echo "$lscpu_result" | grep "Architecture" | awk -F: '{print $2}' | xargs)
cpu_model=$(echo "$lscpu_result" | grep "Model name" | awk -F: '{print $2}' | xargs)
byte_order=$(echo "$lscpu_result" | grep "Byte Order" | awk -F: '{print $2}' | xargs)

mapfile -t caches <<< "$cache_list"

echo "Displaying CPU Information:"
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
echo ""
###########################################################################################
# Script to display DRAM information
###########################################################################################
if [ "$EUID" -ne 0 ]; then
    if command -V free >/dev/null 2>&1; then
        echo "Displaying DRAM Information (To display detailed DRAM information, please run the script as root):"
        free
    else
        echo "free command is not available. Please install the util-linux package."
        exit 1
    fi
else
    if command -V dmidecode >/dev/null 2>&1; then
        dmidecode_result=$(sudo dmidecode -t memory)

        echo "Displaying Detailed DRAM Information:"
        echo "$dmidecode_result" | awk -F: '
            /^[[:space:]]*Memory Device$/ {
                if (device_count++) print ""
                print "Memory Device " device_count ":"
                in_device = 1
                next
            }
            in_device {
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", $1)
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", $2)
                print " - " $1 ": " $2
            }
        '
    else
        echo "dmidecode command is not available. Please install the util-linux package."
        exit 1
    fi
fi
###########################################################################################
echo ""
###########################################################################################
# Script to display Disk Partition information
###########################################################################################

if command -V lsblk > /dev/null 2>&1; then
    echo "Displaying Disk Information:"
    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
else
    echo "lsblk command is not available. Please install the util-linux package"
fi

###########################################################################################
echo ""
###########################################################################################
# Script to display PCI information
###########################################################################################

if command -V lspci > /dev/null 2>&1; then
    echo "Displaying PCI Information:"
    lspci
else
    echo "lspci command is not available. Please install the pciutils package"
fi

###########################################################################################
echo ""
###########################################################################################
# Script to display USB information
###########################################################################################

if command -V lsusb > /dev/null 2>&1; then
    echo "Displaying USB Information:"
    lsusb
else
    echo "lsusb command is not available. Please install the usbutils package"
fi

###########################################################################################