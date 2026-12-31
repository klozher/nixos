{self, ...}: {
    flake.overlays.default = final: prev:
        prev.lib.packagesFromDirectoryRecursive {
            inherit (final) callPackage;
            directory = ../packages;
        };
    perSystem = {pkgs, ...}: let
        pkgsWithOverlay = pkgs.extend self.overlays.default;
        pkgNames = builtins.attrNames (
            pkgs.lib.packagesFromDirectoryRecursive {
                callPackage = _: _: null;
                directory = ../packages;
            }
        );
        in { packages = pkgs.lib.genAttrs pkgNames (name: pkgsWithOverlay.${name}); };
}
