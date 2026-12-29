{pkgs, ...}: {
	home.packages = with pkgs; [
		xhost
	];
}
