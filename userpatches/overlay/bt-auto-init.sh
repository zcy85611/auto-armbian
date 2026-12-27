#!/bin/bash
SDIO_IDS=$(cat /sys/bus/sdio/devices/*/uevent 2>/dev/null | grep "SDIO_ID=" | cut -d= -f2)

if echo "$SDIO_IDS" | grep -qi "C8A1:"; then
    modprobe aic8800_btlpm
    hciattach /dev/ttyS2 any 1500000 flow &
elif echo "$SDIO_IDS" | grep -qi "024C:"; then
    rtk_hciattach -n -s 115200 /dev/ttyS2 rtk_h5 &
elif echo "$SDIO_IDS" | grep -qi "02D0:"; then
    hciattach /dev/ttyS2 bcm43xx 1500000 flow &
elif echo "$SDIO_IDS" | grep -qi "2355:"; then
    modprobe sprdbt_tty
fi
