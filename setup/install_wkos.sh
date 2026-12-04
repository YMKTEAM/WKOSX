#!/bin/bash
clear
cat << "EOF"
__        __   _     _  __           ___  ____  
\ \      / /__| |__ | |/ /___ _   _ / _ \/ ___| 
 \ \ /\ / / _ \ '_ \| ' // _ \ | | | | | \___ \ 
  \ V  V /  __/ |_) | . \  __/ |_| | |_| |___) |
   \_/\_/ \___|_.__/|_|\_\___|\__, |\___/|____/ 
                              |___/             
							  
----- WebKeyOS | TENSOR CORE Installer GXDEV -----	
----------------------------- v3.X.X LTS ---------
EOF

echo ""

# Prompt the user to agree to the GPLv3 SNK Navi license
read -p "Install WebKeyOS v3.X.X LTS, ¿do you want to continue? (y/n) " agree

if [[ $agree != "y" ]]; then
  echo "Starting preparations for WebKeyOS Core."
  exit 1
fi

HOMEDIR=$( getent passwd "$USER" | cut -d: -f6 )

if [ $USER = root ] ; then
  echo "You are root";
  sudo=""
else
  sudo="sudo "
fi

# Create the required folder structure to hold the installation
cd ~/ || exit
mkdir webkeyos
cd webkeyos || exit

# Run apt-updates Linux
clear
echo "Check linux Update"
${sudo}apt-get update

clear
echo "Full linux Upgrade"
${sudo}apt-get full-upgrade -y

clear
echo "Install or Update Net-Tools (Ffmpeg)"
${sudo}apt-get install ffmpeg net-tools -y

clear
echo "Install or Update Tools (Samba)"
${sudo}apt-get install samba -y
clear

# Determine the CPU architecture of the host
if [[ $(uname -m) == "x86_64" ]]; then
  arch="amd64"
elif [[ $(uname -m) == "aarch64" ]]; then
  arch="arm64"
elif [[ $(uname -m) == "armv"* ]]; then
  arch="arm"
else
  read -p "Enter the target architecture Core (e.g. linux_amd64, darwin_amd64, windows_amd64): " arch
fi

# Download the corresponding executable from Release Oficial / NAVI
if [[ $arch == "amd64" ]]; then
  download_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/webkeyos_linux_amd64"
elif [[ $arch == "arm64" ]]; then
  download_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/webkeyos_linux_arm64"
elif [[ $arch == "arm" ]]; then
  download_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/webkeyos_linux_arm"
elif [[ $arch == "windows_amd64" ]]; then
  download_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/webkeyos_windows_amd64.exe"
elif [[ $arch == "windows_arm64" ]]; then
  download_url="" #webkeyos_windows_arm64.exe
else
  download_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/webkeyos_${arch}"
fi

# Download the WebKeyOS binary
echo "Downloading WebKeyOS Core from ${download_url} ..."
wget -O webkeyos "${download_url}"
chmod +x webkeyos

# Download the Webpack
wget -O wkui.tar.gz "https://github.com/YMKTEAM/WKOSX/releases/download/OS/wkui.tar.gz"

# Check if the platform is supported for the LauncherOTA
if [[ "$arch" == "amd64" || "$arch" == "arm" || "$arch" == "arm64" ]]; then
  # Ask if the user wants to install the Launcher
  read -p "Do you want to install the WebKeyOS LauncherOTA updates? [y/n] " answer
  case ${answer:0:1} in
      y|Y )
          # Download the appropriate binary
          echo "Downloading WebKeyOS LauncherOTA from GITHUB/ ..."
          case "$arch" in
              amd64)
                  launcher_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/launcherOTA_linux_amd64"
                  ;;
              arm)
                  launcher_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/launcherOTA_linux_arm"
                  ;;
              arm64)
                  launcher_url="https://github.com/YMKTEAM/WKOSX/releases/download/OS/launcherOTA_linux_arm64"
                  ;;
              *)
                  echo "Unsupported architecture for WebKeyOS LauncherOTA"
                  ;;
          esac
          if [[ -n "$launcher_url" ]]; then
              wget -O launcher "${launcher_url}"
              chmod +x launcher
              echo "WebKeyOS LauncherOTA has been installed successfully!"
          fi
          ;;
      * )
          echo "WebKeyOS LauncherOTA installation skipped"
          ;;
  esac
fi

# Ask for setup name
read -p "Enter setup name (default: WebKeyOS): " webkeyosname
webkeyosname=${webkeyosname:-WebKeyOS}

# Ask for preferred listening port
read -p "Enter preferred listening port (default: 8080): " webkeyosport
webkeyosport=${webkeyosport:-8080}

# Check if LauncherOTA exists
if [[ -f "./launcher" ]]; then
  # Create start.sh with LauncherOTA command
  echo "#!/bin/bash" > start.sh
  echo "${sudo}./launcher -port=$webkeyosport -hostname=\"$webkeyosname\"" >> start.sh
else
  # Create start.sh with WebKeyOS Core command
  echo "#!/bin/bash" > start.sh
  echo "${sudo}./webkeyos -port=$webkeyosport -hostname=\"$webkeyosname\"" >> start.sh
fi

# Make start.sh executable
chmod +x start.sh

echo "Setup name: $webkeyosname"
echo "Preferred listening port: $webkeyosport"
echo "start.sh in ./webkeyos created successfully!"

# Ask if user wants to install WebKeyOS Core services to systemd / auto start WebKeyOS
if [[ $(uname) == "Linux" ]]; then
    read -p "Do you want to install WebKeyOS Core to systemd service? (y/n)" -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # Get current user
        CURRENT_USER=$(whoami)
		
		${sudo}touch /etc/systemd/system/webkeyos.service
		${sudo}chmod 777 /etc/systemd/system/webkeyos.service
        # Create systemd WKOS Core service file
        cat <<EOF > /etc/systemd/system/webkeyos.service
[Unit]
Description=WebKeyOS Core Cloud Service | G.M.S Labs Software
After=systemd-networkd-wait-online.service network-online.target
Wants=systemd-networkd-wait-online.service network-online.target

[Service]
Type=simple
ExecStartPre=/bin/sleep 30
WorkingDirectory=${HOMEDIR}/webkeyos/
ExecStart=/bin/bash ${HOMEDIR}/webkeyos/start.sh

Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF
		${sudo}chmod 644 /etc/systemd/system/webkeyos.service
		
        # Reload systemd daemon and enable service
        ${sudo}systemctl daemon-reload
        ${sudo}systemctl enable webkeyos.service
		${sudo}systemctl start webkeyos.service
        echo "WebKeyOS Core v3.X.X LTS installation completed!"
		ip_address=$(hostname -I | awk '{print $1}')
		echo "Please continue the system setup at http://$ip_address:$webkeyosport/"
    fi
else
	echo "WebKeyOS installation completed! Execute start.sh to startup your WebKeyOS Core system."
fi
