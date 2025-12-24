{
	description = "My macOS system configuration";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

		home-manager.url = "github:nix-community/home-manager/master";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";

		nix-darwin.url = "github:nix-darwin/nix-darwin/master";
		nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

		nix-homebrew.url = "github:zhaofengli/nix-homebrew/main";
	};

	outputs =
		{
			self,
			nix-darwin,
			nixpkgs,
			home-manager,
			nix-homebrew,
			...
		}@inputs:
		let
			primaryUser = "hartmantis";
		in
		{
			darwinConfigurations."Cheeses-Mac-Studio" = nix-darwin.lib.darwinSystem {
				system = "aarch64-darwin";
				modules = [
					./nix-darwin
					./hosts/Cheeses-Mac-Studio/configuration.nix
				];
				specialArgs = { inherit inputs self primaryUser; };
			};

		};
}
