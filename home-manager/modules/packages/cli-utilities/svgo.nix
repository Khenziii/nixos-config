{pkgs, ...}: {
	home.packages = with pkgs; [
		svgo
	];
}
