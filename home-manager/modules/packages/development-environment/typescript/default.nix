{lib, ...}: let
	currentDirectoryPaths = lib.internal.allPathsByDirectory ./.;
	pathsToExcludeFromImport = [
		./ts-node.nix # `ts-node` is no longer in nixpkgs now that `nodePackages` have been removed.
	];
	pathsToImport =
		lib.internal.exclude {
			elements = currentDirectoryPaths;
			exclude = pathsToExcludeFromImport;
		};

in {
	imports = pathsToImport;
}
