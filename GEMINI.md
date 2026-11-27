# jbl-quantum-battery

## How I use this
- A tray icon I run every day on my own KDE desktop for a JBL Quantum 810/910 wireless headset's battery level, started by a systemd user service.
- Published on GitHub for other Linux users; installed with `install.sh` (script in `~/.local/bin`, user service, udev rule).
- Runs as the logged-in user and only reads the USB dongle.
- Review for: wrong readings, crashes, CPU or wakeups while idle, install and uninstall problems on other distros. Not: network or server hardening (it has no network code).
