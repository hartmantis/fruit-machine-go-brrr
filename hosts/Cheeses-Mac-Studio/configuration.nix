{
	lib,
	pkgs,
	primaryUser,
	...
}:
let
	brewsThatNeedLoggingIn = [
		{
			name = "1Password";
			path = "/Applications/1Password.app";
		}
	];
in {
	networking.hostName = "Cheeses-Mac-Studio";

	# Host-specific Homebrew taps
	homebrew.taps = [
		"hartmantis/homebrew-formulae" # My Homebrew repo
		"supersonic-app/supersonic" # Supersonic music player's tap
	];


	# Host-specific Homebrew casks
	homebrew.casks = [
		# Public
		"1password" # Password manager
		"alfred" # Spotlight replacement, still better
		"discord" # Proprietary chat, voice, video
		"jellyfin-media-player" # Home media center client
		"music-presence" # Rich music presence for Discord
		"protonvpn" # The Proton VPN client
		"tidal" # High-res music streaming

		"supersonic-app/supersonic/supersonic" # Navidrome-compatible music player

		"hartmantis/homebrew-formulae/feishin" # Navidrome-compatible music player
	];

	# App Store apps
	homebrew.masApps = {
		"Amperfy Music" = 1530145038;
	};

	# Host-specific home-manager configuration
	#home-manager.users.${primaryUser} = {
	#	programs = {
	#	};
	#};

	# Print a reminder message to the console for any newly-installed
	# apps that need manual follow-up actions.
	#system.activationScripts = lib.listToAttrs (map (app: lib.nameValuePair app.name {
	#	text = ''
	#		#!/usr/bin/env bash

	#		if [ ! -d "${app.path}" ]; then
	#			echo
	#			echo "⚠️  [nix-darwin] The Homebrew app '${app.name}' was freshly installed"
	#			echo "👉  Remember to open it up and log in"
	#			echo
	#		fi
	#	''; }) brewsThatNeedLoggingIn);
	#system.activationScripts.test.text = ''
	#	echo "HI HELLO I AM HERE" | wall
	#'';

	#config.warnings = (
	#	"This is a test"
	#);
}
