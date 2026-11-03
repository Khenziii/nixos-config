{pkgs, ...}: {
	home.packages = with pkgs; [
		fx
	];
}
