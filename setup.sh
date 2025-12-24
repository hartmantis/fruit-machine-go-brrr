#!/bin/bash
#
# A short script to prepare a new macOS machine for our Nix configs. This script
# will:
#
# 1. Install Lix if it isn't already

set -euo pipefail

SCRIPT_PATH="$(realpath $0)"
SCRIPT_DIR="$(dirname "$SCRIPT_PATH")"

# Format and print a prominent informational message.
headline() {
	local msg="$1"
	echo -n "##"
	echo -n "$msg" | sed 's/./#/g'
	echo "##"
	echo "# ${msg} #"
	echo -n "##"
	echo -n "$msg" | sed 's/./#/g'
	echo "##"
}

# Print a successful emoji and newline.
succeed() {
	echo "✅"
}

# Print a failure emoji and newline.
fail() {
	echo "🚨"
}

# Print a todo emoji and newline.
todo() {
	echo "🔜"
}

# Print a status message padded with dots to 60 characters, with no newline at
# the end.
status() {
	local msg="$1"
	local msg_len=$(echo "$msg" | wc -c)

	echo -n "➡️  ${msg}"
	for n in $(seq $msg_len 57); do
		echo -n "."
	done
}

install_xcode_tools() {
	status "Checking whether Xcode developer tools are installed"
	if ! xcode-select -p &> /dev/null; then
		todo
		headline "Installing Xcode developer tools"
		xcode-select --install
		echo -n ">>> Waiting for Xcode install to complete"
		while ! xcode-select -p &> /dev/null; do
			echo -n "."
			sleep 2
		done
	fi
	succeed
}

install_lix() {
	status "Checking whether Lix is installed"
	if ! which -s nix; then
		todo
		headline "Installing Lix"
		curl -sSf -L https://install.lix.systems/lix | sh -s -- install --enable-flakes --no-confirm
		. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
	else
		succeed
	fi
}

configure_nix_darwin() {
	status "Checking whether nix-darwin is configured"
	if [ ! -d /etc/nix-darwin ]; then
		todo
		headline "Configuring nix-darwin"
		sudo cp -r "$SCRIPT_DIR" /etc/nix-darwin
		sudo chown -R $(id -nu):$(id -ng) /etc/nix-darwin
		sudo nix run --extra-experimental-features flakes nix-darwin/master#darwin-rebuild -- switch
	else
		succeed
	fi
}

cat << EOF
          _____                    _____                    _____                    _____          
         /\    \                  /\    \                  /\    \                  /\    \         
        /::\    \                /::\    \                /::\    \                /::\    \        
       /::::\    \              /::::\    \              /::::\    \              /::::\    \       
      /::::::\    \            /::::::\    \            /::::::\    \            /::::::\    \      
     /:::/\:::\    \          /:::/\:::\    \          /:::/\:::\    \          /:::/\:::\    \     
    /:::/__\:::\    \        /:::/__\:::\    \        /:::/__\:::\    \        /:::/__\:::\    \    
   /::::\   \:::\    \      /::::\   \:::\    \      /::::\   \:::\    \      /::::\   \:::\    \   
  /::::::\   \:::\    \    /::::::\   \:::\    \    /::::::\   \:::\    \    /::::::\   \:::\    \  
 /:::/\:::\   \:::\ ___\  /:::/\:::\   \:::\____\  /:::/\:::\   \:::\____\  /:::/\:::\   \:::\____\ 
/:::/__\:::\   \:::|    |/:::/  \:::\   \:::|    |/:::/  \:::\   \:::|    |/:::/  \:::\   \:::|    |
\:::\   \:::\  /:::|____|\::/   |::::\  /:::|____|\::/   |::::\  /:::|____|\::/   |::::\  /:::|____|
 \:::\   \:::\/:::/    /  \/____|:::::\/:::/    /  \/____|:::::\/:::/    /  \/____|:::::\/:::/    / 
  \:::\   \::::::/    /         |:::::::::/    /         |:::::::::/    /         |:::::::::/    /  
   \:::\   \::::/    /          |::|\::::/    /          |::|\::::/    /          |::|\::::/    /   
    \:::\  /:::/    /           |::| \::/____/           |::| \::/____/           |::| \::/____/    
     \:::\/:::/    /            |::|  ~|                 |::|  ~|                 |::|  ~|          
      \::::::/    /             |::|   |                 |::|   |                 |::|   |          
       \::::/    /              \::|   |                 \::|   |                 \::|   |          
        \::/____/                \:|   |                  \:|   |                  \:|   |          
         ~~                       \|___|                   \|___|                   \|___|          
=====================================================================================================

EOF

install_xcode_tools
install_lix
configure_nix_darwin
