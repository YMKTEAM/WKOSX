![](https://i.imgur.com/waxVImv.png)
WebKeyOS - Sistema operativo de escritorio web para plataformas de baja potencia y Portables USB Key's

Kernel v3.1.7 LTS (Build Stable) | Web UI v4.1.1 | LauncherOTA v2.1

Subservicios - https://github.com/XDEVGMS/WKLabs

WebApp - https://github.com/YMKTEAM/WKOSX/tree/main/WebApp

Background Login - https://github.com/XDEVGMS/WK0S/tree/main/WKBGround

Idiomas+ - https://github.com/YMKTEAM/WKOSX/tree/main/LNG

Hecho con ❤️ por el equipo de XDEV Team, Nayeli, Kenai y ZKS.

![](https://i.imgur.com/waxVImv.png)

Install WKOS from the Terminal

Linux (armv6 / v7, arm64 and amd64)

*(e.g. Raspberry Pi 4B, Raspberry Pi Zero W, Orange Pi, tiny VPS on lightsail or ramnode, only tested with Debian based Linux)*

Install the latest version of Raspberry Pi OS / Armbian / Debian on an SD card / boot drive and boot it up. After setup and initialization is done, connect to it via SSH or use the Terminal App on your desktop to enter the following command

```bash
wget -O install_wkos.sh https://raw.githubusercontent.com/YMKTEAM/WKOSX/refs/heads/main/setup/install_wkos.sh && bash install_wkos.sh
```

Uninstall WKOS from the terminal

```bash
wget -O uninstall_wkos.sh https://raw.githubusercontent.com/YMKTEAM/WKOSX/refs/heads/main/setup/uninstall_wkos.sh && bash uninstall_wkos.sh
```

![](https://i.imgur.com/waxVImv.png)

Features
User Interface

    Web Desktop Interface
    Ubuntu remix Windows style startup menu and task bars
    Clean and easy to use File Manager (Support drag drop, upload etc)
    Simplistic System Setting Menu
    No-bull-shit module naming scheme

Networking

    Basic Realtime Network Statistic
    Static Web Server (with build in Web Editor!)
    mDNS discovery + SSDP broadcast
    UPnP Port Forwarding
    WiFi Management (Support wpa_supplicant for Rpi or nmcli for Armbian)

File / Disk Management

    Mount Disk Utilities
        Local File Systems (ext4, NTFS, FAT etc)
        Remote File Systems (WebDAV, SMB, SFTP etc)

    Build in Network File Sharing Servers
        FTP, WebDAV, SFTP
        Basic Auth based simple HTTP interface for legacy devices with outdated browser

    Virtual File System + Sandbox Architecture

    File Sharing (Similar to Google Drive)

    Basic File Operations with Real-time Progress (Copy / Cut / Paste / New File or Folder etc)

Security

    oAuth
    LDAP
    IP White / Blacklist
    Exponential login timeout

Extensibility

    ECMA5 (JavaScript like) scripting interface
    3rd party Go / Python module development with sub-service reverse proxy

Others

    Require as little as 512MB system memory and 1.5GB system storage
    Base on one of the most stable Linux distro - Debian
    Support for Responsive Web Design (RWD) for different screen size
    Support use as Progress WebApp (PWA) on mobile devices
    Support desktop devices with touch screen
