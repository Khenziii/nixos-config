{pkgs, ...}: {
	environment.systemPackages = with pkgs; [
		lxsession
	];
}
