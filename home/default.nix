{ primaryUser, ... }:
{
	imports = [
		./packages.nix
	];

	home = {
		username = primaryUser;
		stateVersion = "25.05";
		sessionVariables = {
			# Shared environment variables
		};
	};
}
