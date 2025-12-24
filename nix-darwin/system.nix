{ self, ... }:
{
	system = {
		stateVersion = 6;
		configurationRevision = self.rev or self.dirtyRev or null;

		defaults = {
			dock = {
				autohide = true;
				magnification = true;
			};
		};
	};
}
