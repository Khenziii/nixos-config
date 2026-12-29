{
	pkgs,
	lib,
	...
}: let
	currentDirectoryPaths = lib.internal.allPathsByDirectory ./.;
	pathsToExcludeFromImport = [
		./thefuck.nix # This is no longer maintained.
		./minio-client.nix # This is no longer maintained.
		./jmtpfs.nix # This is no longer maintained. Has been replaced with `android-file-transfer`.
		./neofetch.nix # This is no longer maintained. Has been replaced with `hyfetch`.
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
