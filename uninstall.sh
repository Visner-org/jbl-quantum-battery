#!/bin/sh
# Removes jbl-quantum-battery for the current user, and the udev rule (sudo).
set -e
if [ "$(id -u)" = 0 ]; then
    echo "Run this as your own user, not with sudo: it asks for sudo itself for the udev rule."
    exit 1
fi
systemctl --user disable --now jbl-quantum-battery.service 2>/dev/null || true
rm -f "$HOME/.local/bin/jbl-quantum-battery" "$HOME/.config/systemd/user/jbl-quantum-battery.service"
systemctl --user daemon-reload
if [ -f /etc/udev/rules.d/70-jbl-quantum-battery.rules ]; then
    sudo rm /etc/udev/rules.d/70-jbl-quantum-battery.rules
    sudo udevadm control --reload
    # take back the access the rule gave, without replugging the dongle
    sudo udevadm trigger --action=change --subsystem-match=hidraw
fi
echo "Removed."
