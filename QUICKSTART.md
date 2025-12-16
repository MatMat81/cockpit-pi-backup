# Quick Start Guide

Get up and running with Cockpit Pi Backup in 5 minutes!

## 1. Prerequisites

```bash
# Install Cockpit (if not already installed)
sudo apt update
sudo apt install -y cockpit

# Enable and start Cockpit
sudo systemctl enable --now cockpit.socket

# Install PiShrink (recommended)
wget https://raw.githubusercontent.com/Drewsif/PiShrink/master/pishrink.sh
chmod +x pishrink.sh
sudo mv pishrink.sh /usr/local/bin/pishrink
```

## 2. Install Plugin

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/cockpit-pi-backup.git
cd cockpit-pi-backup

# Run installer
sudo ./install.sh

# Restart Cockpit
sudo systemctl restart cockpit
```

## 3. Access Cockpit

Open your browser and navigate to:

```
https://your-raspberry-pi-ip:9090
```

Login with your Pi credentials (default: user `pi`)

## 4. Create Your First Backup

1. Click on **"Backup"** in the left sidebar
2. Click **"Administrativer Zugang"** (Administrative Access) at the top right
3. Select backup target:
   - **USB-Laufwerk** - For external USB drive
   - **Lokale SD-Karte** - For backup to same SD card (requires space)
4. Configure options:
   - ✅ **PiShrink** - Highly recommended (reduces 32GB → ~2GB)
   - ✅ **Gzip** - Additional compression (~30% more savings)
5. Click **"Backup starten"** (Start Backup)
6. Wait 30-90 minutes or close browser (backup continues!)

## 5. Monitor Progress

Return anytime to check progress:

- **Live Status-Monitor** - Real-time updates every 10 seconds
- **Backup-Fortschritt** - Progress bar with phases
- **Detailliertes Log** - Full backup log

## 6. Restore from Backup

When needed, restore your backup to a new SD card:

```bash
# On your computer (Linux/Mac):

# Decompress backup
gunzip pi-backup-2025-12-16_15-30-00.img.gz

# Write to SD card (CAUTION: This erases the SD card!)
sudo dd if=pi-backup-2025-12-16_15-30-00.img of=/dev/sdX bs=4M status=progress
sudo sync

# Insert SD card into Raspberry Pi and boot!
```

**⚠️ IMPORTANT:** Replace `/dev/sdX` with your actual SD card device (e.g., `/dev/sdb`)

## Common Issues

### "Admin-Rechte benötigt" (Admin Rights Required)

**Solution:** Click "Administrativer Zugang" (top right) to enable admin mode

### "Kein USB gemountet" (No USB Mounted)

**Solution:** 
1. Insert USB drive
2. Wait 5 seconds
3. Click "USB neu erkennen" button

### Backup Takes Forever

**Normal:** 
- Without PiShrink: ~45 minutes
- With PiShrink: ~60-75 minutes
- With Compression: +10-15 minutes

**Tip:** Enable both PiShrink and Compression - the time is worth the space savings!

### Not Enough Space

**Check space:**
```bash
df -h /media/pi/YOUR_USB
```

**Requirement:**
- Without PiShrink: Full SD card size (e.g., 32GB)
- With PiShrink: ~2-4GB for typical 32GB SD card with 8GB used

## Tips

1. **Use USB Storage** - Faster and safer than backing up to same SD card
2. **Enable PiShrink** - Saves 80-90% of space
3. **Enable Compression** - Additional 30-40% savings
4. **Regular Backups** - Backup before major system changes
5. **Test Restores** - Verify your backups work by testing restore on spare SD card

## Next Steps

- Read the full [README.md](README.md) for detailed documentation
- Check [TROUBLESHOOTING.md](README.md#troubleshooting) if you encounter issues
- Contribute improvements via [CONTRIBUTING.md](CONTRIBUTING.md)

---

**Happy Backing Up! 🎉**
