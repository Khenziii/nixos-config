{
	pkgs,
	lib,
	...
}: let
	currentDirectoryPaths = lib.internal.allPathsByDirectory ./.;
	pathsToExcludeFromImport = [
		./thefuck.nix # This is no longer maintained.
		./minio-client.nix # This is no longer maintained.
		./jmtpfs.nix # This is no longer maintained. TODO: find a replacement and use it in the `mountandroid` alias.
		./neofetch.nix # This is no longer maintained. TODO: replace with an alternative (perhaps you could keep your old config?)
		./guess-the-number-asm.nix
	];
	pathsToImport =
		lib.internal.exclude {
			elements = currentDirectoryPaths;
			exclude = pathsToExcludeFromImport;
		};

	guess-the-number-asm = pkgs.callPackage ./guess-the-number-asm.nix {};
in {
	imports = pathsToImport;

	home.packages = [
		guess-the-number-asm
	];
}
