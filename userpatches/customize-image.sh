#!/bin/bash
set -e

if [ -d /tmp/overlay/firmware ]; then
    echo ">>> Copying all vendor wireless firmware to /lib/firmware/ ..."
    mkdir -p /lib/firmware
    cp -rf /tmp/overlay/firmware/* /lib/firmware/
    # 修正文件权限，防止内核驱动因权限问题读取失败
    find /lib/firmware/ -type f -exec chmod 644 {} +
fi

if [ -f /tmp/overlay/bt-auto-init.sh ]; then
    cp -f /tmp/overlay/bt-auto-init.sh /usr/local/bin/bt-auto-init.sh
    chmod +x /usr/local/bin/bt-auto-init.sh

    cat << 'SERVICE' > /etc/systemd/system/bt-auto-init.service
[Unit]
Description=Auto-detect SDIO chip and initialize Bluetooth
After=local-fs.target systemd-udev-settle.service

[Service]
Type=oneshot
ExecStart=/usr/local/bin/bt-auto-init.sh
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
SERVICE
    systemctl enable bt-auto-init.service
fi
