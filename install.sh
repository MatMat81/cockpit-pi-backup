#!/bin/bash
# Cockpit Pi Backup - Installer
# MIT License

set -e

echo "🗂️  Cockpit Pi Backup - Installer"
echo "=================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "❌ Bitte als root ausführen: sudo ./install.sh"
    exit 1
fi

# Check if Cockpit is installed
if ! command -v cockpit-bridge &> /dev/null; then
    echo "❌ Cockpit ist nicht installiert!"
    echo "Installation: sudo apt install cockpit"
    exit 1
fi

echo "✅ Cockpit gefunden"

# Check for dependencies
echo ""
echo "Prüfe Abhängigkeiten..."

MISSING_DEPS=()

if ! command -v parted &> /dev/null; then
    MISSING_DEPS+=("parted")
fi

if ! command -v gzip &> /dev/null; then
    MISSING_DEPS+=("gzip")
fi

if [ ${#MISSING_DEPS[@]} -gt 0 ]; then
    echo "⚠️  Fehlende Abhängigkeiten: ${MISSING_DEPS[*]}"
    echo "Installation: sudo apt install ${MISSING_DEPS[*]}"
    exit 1
fi

echo "✅ Alle Abhängigkeiten vorhanden"

# Check for PiShrink
if ! command -v pishrink &> /dev/null; then
    echo ""
    echo "⚠️  PiShrink nicht gefunden!"
    echo "PiShrink ist optional, aber sehr empfohlen."
    echo ""
    echo "Installation:"
    echo "  wget https://raw.githubusercontent.com/Drewsif/PiShrink/master/pishrink.sh"
    echo "  chmod +x pishrink.sh"
    echo "  sudo mv pishrink.sh /usr/local/bin/pishrink"
    echo ""
    read -p "Trotzdem fortfahren? (j/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[JjYy]$ ]]; then
        exit 1
    fi
else
    echo "✅ PiShrink gefunden"
fi

# Create directories
echo ""
echo "Erstelle Verzeichnisse..."

mkdir -p /usr/share/cockpit/backup
mkdir -p /usr/local/bin
mkdir -p /mnt/backup-local

echo "✅ Verzeichnisse erstellt"

# Copy plugin files
echo ""
echo "Kopiere Plugin-Dateien..."

cp -v backup/manifest.json /usr/share/cockpit/backup/
cp -v backup/index.html /usr/share/cockpit/backup/

echo "✅ Plugin-Dateien kopiert"

# Copy scripts
echo ""
echo "Kopiere Backup-Scripts..."

cp -v scripts/pi-backup-advanced /usr/local/bin/
cp -v scripts/pi-backup-start /usr/local/bin/

chmod +x /usr/local/bin/pi-backup-advanced
chmod +x /usr/local/bin/pi-backup-start

echo "✅ Scripts installiert"

# Setup sudoers
echo ""
echo "Konfiguriere sudo-Rechte..."

# Get the current user (who invoked sudo)
REAL_USER="${SUDO_USER:-$USER}"

cat > /etc/sudoers.d/cockpit-backup <<EOF
# Cockpit Pi Backup - sudo rules
# Allow pi user to run backup scripts without password
$REAL_USER ALL=(ALL) NOPASSWD: /usr/local/bin/pi-backup-advanced
$REAL_USER ALL=(ALL) NOPASSWD: /usr/local/bin/pi-backup-start
$REAL_USER ALL=(ALL) NOPASSWD: /bin/systemctl start pi-backup-job-*
$REAL_USER ALL=(ALL) NOPASSWD: /bin/systemctl stop pi-backup-job-*
$REAL_USER ALL=(ALL) NOPASSWD: /bin/systemctl status pi-backup-job-*
EOF

chmod 440 /etc/sudoers.d/cockpit-backup

echo "✅ sudo-Rechte konfiguriert"

# Restart Cockpit
echo ""
echo "Starte Cockpit neu..."

systemctl restart cockpit

echo "✅ Cockpit neu gestartet"

# Success message
echo ""
echo "=================================="
echo "✅ Installation erfolgreich!"
echo "=================================="
echo ""
echo "Öffne Cockpit in deinem Browser:"
echo "  https://$(hostname -I | awk '{print $1}'):9090"
echo ""
echo "Das Backup-Plugin findest du im Menü unter 'Backup'"
echo ""
echo "Hinweise:"
echo "  - Aktiviere 'Administrativer Zugang' oben rechts"
echo "  - PiShrink ist optional, wird empfohlen"
echo "  - Backups benötigen 30-90 Minuten"
echo ""
