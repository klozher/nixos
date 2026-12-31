{inputs, self, ...}:
let
    mkHost = host: system:
        inputs.nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit inputs self; };
            modules = with self.nixosModules; [
                ../hosts/${host}
                {   networking.hostName = host;
                    nixpkgs.overlays = [ self.overlays.default ];
                }
                base
                home-manager
                state
                persist
                zsh
                neovim-base
            ];
        };
in {
        flake.nixosConfigurations = builtins.mapAttrs mkHost {
            gurren = "x86_64-linux";
            lagann = "x86_64-linux";
            t50 = "x86_64-linux";
            giga = "x86_64-linux";
            pipa = "aarch64-linux";
        };
}
