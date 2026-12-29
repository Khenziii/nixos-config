{pkgs, ...}: {
	home.packages = with pkgs; [
		supertux
	];
}
