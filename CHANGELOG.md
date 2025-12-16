# Changelog

## [1.0.0] - 2025-12-16

### Added
- Initial release
- Full SD card backup with dd
- PiShrink integration
- Gzip compression
- Background service via systemd
- Live progress monitoring
- Admin access detection for Cockpit 287+
- USB and local storage support
- Backup history viewer
- Cancel backup functionality

### Technical
- Compatible with Cockpit 287+ (Debian Bookworm)
- Tested on Raspberry Pi 4
- Admin detection via `id -u` with superuser:try
