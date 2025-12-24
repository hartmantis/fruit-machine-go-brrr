{
	pkgs,
	inputs,
	self,
	primaryUser,
	...
}:
{
	imports = [
		./homebrew.nix
		./system.nix
		./networking.nix
		./power.nix
		inputs.home-manager.darwinModules.home-manager
		inputs.nix-homebrew.darwinModules.nix-homebrew
	];

	nix = {
		settings = {
			experimental-features = [
				"nix-command"
				"flakes"
			];
			# Disabled due to https://github.com/NixOS/nix/issues/7273
			# auto-optimise-store = true;
		};
		enable = false; # Using Lix Installer
	};

	nixpkgs.config.allowUnfree = true;

	# homebrew installation manager
	nix-homebrew = {
		user = primaryUser;
		enable = true;
		autoMigrate = true;
	};

	# home-manager config
	home-manager = {
		useGlobalPkgs = true;
		useUserPackages = true;
		users.${primaryUser} = {
			imports = [
				../home
			];
		};
		extraSpecialArgs = {
			inherit inputs self primaryUser;
		};
	};

	# macOS-specific settings
	system.primaryUser = primaryUser;
	users.users.${primaryUser} = {
		home = "/Users/${primaryUser}";
	};
	environment = {
		systemPath = [
			"/opt/homebrew/bin"
		];
		pathsToLink = [ "/Applications" ];
	};
}
