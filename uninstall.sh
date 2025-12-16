#!/bin/bash
# Cockpit Pi Backup - Uninstaller
# MIT License

set -e

echo "🗂️  Cockpit Pi Backup - Deinstaller"
echo "===================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "❌ Bitte als root ausführen: sudo ./uninstall.sh"
    exit 1
fi

echo "⚠️  WARNUNG: Dies wird das Cockpit Pi Backup Plugin entfernen."
echo ""
read -p "Fortfahren? (j/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[JjYy]$ ]]; then
    echo "Abgebrochen."
    exit 0
fi

# Stop any running backups
echo ""
echo "Stoppe laufende Backups..."
systemctl stop pi-backup-job-* 2>/dev/null || true
echo "✅ Backups gestoppt"

# Remove plugin files
echo ""
echo "Entferne Plugin-Dateien..."
rm -rf /usr/share/cockpit/backup
echo "✅ Plugin-Dateien entfernt"

# Remove scripts
echo ""
echo "Entferne Backup-Scripts..."
rm -f /usr/local/bin/pi-backup-advanced
rm -f /usr/local/bin/pi-backup-start
echo "✅ Scripts entfernt"

# Remove sudoers
echo ""
echo "Entferne sudo-Konfiguration..."
rm -f /etc/sudoers.d/cockpit-backup
echo "✅ sudo-Konfiguration entfernt"

# Ask about backup directory
echo ""
read -p "Backup-Verzeichnis /mnt/backup-local entfernen? (j/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[JjYy]$ ]]; then
    rm -rf /mnt/backup-local
    echo "✅ Backup-Verzeichnis entfernt"
else
    echo "ℹ️  Backup-Verzeichnis behalten"
fi

# Ask about log files
echo ""
read -p "Log-Dateien in /tmp entfernen? (j/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[JjYy]$ ]]; then
    rm -f /tmp/pi-backup.log
    rm -f /tmp/pi-backup-status.txt
    echo "✅ Log-Dateien entfernt"
else
    echo "ℹ️  Log-Dateien behalten"
fi

# Restart Cockpit
echo ""
echo "Starte Cockpit neu..."
systemctl restart cockpit
echo "✅ Cockpit neu gestartet"

# Success message
echo ""
echo "===================================="
echo "✅ Deinstallation erfolgreich!"
echo "===================================="
echo ""
echo "Cockpit Pi Backup wurde entfernt."
echo ""
