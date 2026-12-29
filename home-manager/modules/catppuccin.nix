{pkgs,...}: {
	# catppuccin is not enabled globally,
	# because some of my dotfiles are
	# conflicting with all the available themes.
	catppuccin = {
		autoEnable = false;
		flavor = "mocha";
		accent = "mauve";
		kvantum = {
			enable = true;
			apply = true;
		};
		cava = {
			transparent = true;
			enable = true;
		};
		tmux.enable = true;
		swaylock.enable = true;
		mpv.enable = true;
		imv.enable = true;
		fzf.enable = true;
		delta.enable = true;
		# cursors.enable = true; # This doesn't seem to work anymore?
		btop.enable = true;
		zsh-syntax-highlighting.enable = true;
	};

	home.pointerCursor = {
		enable = true;
		name = "catppuccin-mocha-mauve-cursors";
		package = pkgs.catppuccin-cursors.mochaMauve;
		size = 24;
		gtk.enable = true;
		x11.enable = true;
	};
}
