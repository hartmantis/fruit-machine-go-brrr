{ ... }:
{
	homebrew = {
		enable = true;

		onActivation = {
			autoUpdate = false;
			upgrade = true;
			cleanup = "zap";
		};

		caskArgs.no_quarantine = true;
		global.brewfile = true;

		# Homebrew packages common to any host.
		casks = [
			"librewolf"
			"visual-studio-code"
			"zoom"
		];
		brews = [
		];
		taps = [
		];
	};
}
