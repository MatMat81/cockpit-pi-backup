# Cockpit Pi Backup

A comprehensive backup solution for Raspberry Pi systems, designed as a Cockpit plugin.

![Cockpit Pi Backup](screenshot.png)

## Features

✅ **Full System Backup** - Complete SD card image backup with dd  
✅ **PiShrink Integration** - Automatically shrink images to save space  
✅ **Gzip Compression** - Additional compression for smaller backups  
✅ **Background Service** - Backups run as systemd service, survive browser close  
✅ **Live Progress Monitoring** - Real-time status updates and progress tracking  
✅ **USB & Local Storage** - Backup to USB drives or local SD card  
✅ **Backup History** - View and manage all your backups  
✅ **Auto-Resume** - Return anytime to check backup progress  

## Requirements

- Raspberry Pi (tested on Pi 4)
- Debian 12 (Bookworm) or later
- Cockpit 287+
- Root/sudo access

## Installation

### 1. Install Dependencies

```bash
sudo apt update
sudo apt install -y cockpit parted util-linux gzip
```

### 2. Install PiShrink

```bash
wget https://raw.githubusercontent.com/Drewsif/PiShrink/master/pishrink.sh
chmod +x pishrink.sh
sudo mv pishrink.sh /usr/local/bin/pishrink
```

### 3. Install Cockpit Plugin

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/cockpit-pi-backup.git
cd cockpit-pi-backup

# Run installer
sudo ./install.sh
```

### 4. Restart Cockpit

```bash
sudo systemctl restart cockpit
```

## Usage

1. Open Cockpit in your browser: `https://your-pi:9090`
2. Navigate to "Backup" in the left menu
3. Click "Administrativer Zugang" (Administrative Access) at top right
4. Select backup target (USB or Local SD)
5. Configure options (PiShrink, Compression)
6. Click "Backup starten" (Start Backup)
7. Wait 30-90 minutes or close browser - backup runs in background!

## File Structure

```
cockpit-pi-backup/
├── README.md
├── LICENSE
├── install.sh
├── uninstall.sh
├── screenshot.png
├── backup/
│   ├── manifest.json
│   └── index.html
└── scripts/
    ├── pi-backup-advanced
    └── pi-backup-start
```

## Backup Process

1. **Image Creation** (40-50% of time)
   - Uses `dd` to create complete SD card image
   - Progress: 0-50%

2. **Shrinking** (40-50% of time)
   - PiShrink reduces image to minimum size
   - Removes unused space
   - Progress: 50-90%

3. **Compression** (5-10% of time)
   - Gzip compresses the image
   - Additional 30-40% space savings
   - Progress: 90-100%

## Backup Location

- **USB**: `/media/pi/YOUR_USB_NAME/`
- **Local**: `/mnt/backup-local/`

Filename format: `pi-backup-YYYY-MM-DD_HH-MM-SS.img.gz`

## Restoring a Backup

To restore a backup to a new SD card:

```bash
# Decompress
gunzip pi-backup-2025-12-16_15-30-00.img.gz

# Write to SD card (adjust /dev/sdX to your SD card device)
sudo dd if=pi-backup-2025-12-16_15-30-00.img of=/dev/sdX bs=4M status=progress
sudo sync
```

⚠️ **Warning**: This will completely overwrite the target SD card!

## Troubleshooting

### Backup fails with "Permission denied"
- Ensure you enabled "Administrative Access" in Cockpit (top right)
- Check sudoers file: `/etc/sudoers.d/cockpit-backup`

### USB not detected
- Click "USB neu erkennen" button
- Ensure USB is mounted: `df -h`
- Check `/media/pi/` for mounted devices

### Backup runs forever
- Check status: `systemctl status pi-backup-job-*`
- View logs: `/tmp/pi-backup.log`
- Cancel backup via UI button

### Not enough space
- PiShrink reduces 32GB image to ~2-4GB typically
- Enable compression for additional savings
- Clean old backups to free space

## Development

### Project Structure

- `backup/index.html` - Main UI (HTML + JavaScript)
- `backup/manifest.json` - Cockpit plugin metadata
- `scripts/pi-backup-advanced` - Core backup script
- `scripts/pi-backup-start` - Systemd service launcher

### Testing Changes

```bash
# Edit files
nano backup/index.html

# Reinstall
sudo ./install.sh

# Restart Cockpit
sudo systemctl restart cockpit

# Hard reload browser: Ctrl+Shift+R
```

### Debug Mode

Check browser console (F12) and system logs:

```bash
# Cockpit logs
journalctl -u cockpit -f

# Backup logs
tail -f /tmp/pi-backup.log

# Status file
cat /tmp/pi-backup-status.txt
```

## Technical Details

### Architecture

- **Frontend**: Pure HTML/CSS/JavaScript using Cockpit.js API
- **Backend**: Bash scripts with systemd service management
- **Storage**: File-based status tracking in `/tmp/`
- **Permissions**: Sudoers rules for passwordless backup operations

### Key Technologies

- **Cockpit API**: `cockpit.spawn()`, `cockpit.user()`
- **dd**: Block-level SD card imaging
- **PiShrink**: Filesystem resizing and optimization
- **systemd**: Background service management
- **gzip**: Compression

### Performance

Typical backup times (32GB SD card with 8GB used):
- Standard Backup: ~45 minutes
- With PiShrink: ~60 minutes
- With Compression: ~75 minutes

Final sizes:
- Raw image: 32GB
- After PiShrink: ~2.5GB
- After gzip: ~1.8GB (30% reduction)

## Contributing

Contributions welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly on Raspberry Pi
5. Submit a pull request

## License

MIT License - see [LICENSE](LICENSE) file for details

## Credits

- **PiShrink**: https://github.com/Drewsif/PiShrink
- **Cockpit Project**: https://cockpit-project.org/
- **Author**: Mat (with assistance from Claude AI)

## Changelog

### v1.0.0 (2025-12-16)
- Initial release
- Full system backup with dd
- PiShrink integration
- Gzip compression
- Background service support
- Live progress monitoring
- USB and local storage support
- Backup history viewer
- Cockpit 287+ support

## Support

For issues, questions, or suggestions:
- GitHub Issues: https://github.com/YOUR_USERNAME/cockpit-pi-backup/issues
- Tested on: Raspberry Pi 4, Debian 12 (Bookworm), Cockpit 287

## Screenshots

### Main Interface
![Main Interface](screenshot.png)

### Backup Progress
![Progress Monitor](screenshot-progress.png)

### Backup History
![Backup History](screenshot-history.png)

---

**Made with ❤️ for the Raspberry Pi community**
