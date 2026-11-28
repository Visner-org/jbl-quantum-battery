#!/bin/sh
# Installs jbl-quantum-battery for the current user. The udev rule needs sudo when it is new or changed.
set -e
cd "$(dirname "$0")"

if [ "$(id -u)" = 0 ]; then
    echo "Run this as your own user, not with sudo: it asks for sudo itself for the udev rule."
    exit 1
fi
if ! python3 -c 'import PyQt6.QtWidgets' 2>/dev/null; then
    echo "PyQt6 is missing. Install it first (Fedora/Debian/Ubuntu: python3-pyqt6, Arch: python-pyqt6)."
    exit 1
fi

install -Dm755 jbl-quantum-battery "$HOME/.local/bin/jbl-quantum-battery"
install -Dm644 jbl-quantum-battery.service "$HOME/.config/systemd/user/jbl-quantum-battery.service"

if ! cmp -s 70-jbl-quantum-battery.rules /etc/udev/rules.d/70-jbl-quantum-battery.rules; then
    echo "Installing the udev rule (needs sudo)..."
    sudo install -Dm644 70-jbl-quantum-battery.rules /etc/udev/rules.d/70-jbl-quantum-battery.rules
    sudo udevadm control --reload
    sudo udevadm trigger --action=change --subsystem-match=hidraw
fi

systemctl --user daemon-reload
systemctl --user enable jbl-quantum-battery.service
systemctl --user restart jbl-quantum-battery.service
echo "Done. The icon shows up while the headset is on."
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) echo "Note: ~/.local/bin isn't on your PATH, so run --print as ~/.local/bin/jbl-quantum-battery --print" ;;
esac
