#!/bin/bash
clear
cat << "EOF"
__        __   _     _  __           ___  ____  
\ \      / /__| |__ | |/ /___ _   _ / _ \/ ___| 
 \ \ /\ / / _ \ '_ \| ' // _ \ | | | | | \___ \ 
  \ V  V /  __/ |_) | . \  __/ |_| | |_| |___) |
   \_/\_/ \___|_.__/|_|\_\___|\__, |\___/|____/ 
                              |___/             
							  
----- WebKeyOS | TENSOR CORE Uninstall GXDEV -----	
-------------------------------------- v1.0 ------	
EOF

# Ask user to confirm uninstall
read -p "Are you sure you want to uninstall WebKeyOS?
echo "This will delete all data in the WebKeyOS directory. (y/n) " choice

if [ $USER = root ] ; then
  echo "You are root";
  sudo=""
else
  sudo="sudo "
fi

case "$choice" in
  y|Y )
	# Stop the WebKeyOS service if it is running
	if [[ $(uname) == "Linux" ]]; then
		if systemctl status webkeyos >/dev/null 2>&1; then
			${sudo}systemctl stop webkeyos
			echo "Stopped WebKeyOS service."
		fi
	fi

	# Remove the WebKeyOS folder
	cd ~/ || exit
	if [[ -d "webkeyos" ]]; then
		${sudo}rm -rf webkeyos
		echo "Removed WebKeyOS folder."
	fi

	# Remove the WebKeyOS service file
	if [[ $(uname) == "Linux" ]]; then
		if [[ -f "/etc/systemd/system/webkeyos.service" ]]; then
			${sudo}rm /etc/systemd/system/webkeyos.service
			echo "Removed WebKeyOS systemd service file."
		fi
	fi
	${sudo}systemctl daemon-reload
	echo "WebKeyOS has been uninstalled successfully!"
	;;
  n|N ) 
    echo "Uninstall cancelled"
    ;;
  * ) 
    echo "Invalid input, uninstall cancelled"
    ;;
esac
