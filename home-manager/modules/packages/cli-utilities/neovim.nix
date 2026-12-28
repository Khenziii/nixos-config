{pkgs, ...}: {
	programs.neovim = {
		enable = true;
		withRuby = true;
		withPython3 = true;
		extraLuaPackages = ps: [ps.magick];
		extraPackages = with pkgs; [imagemagick];
	};
}
