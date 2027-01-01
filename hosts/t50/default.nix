{self, ... }:
{
    imports = with self.nixosModules; [
        ./hardware.nix
        agenix
        desktop-plasma
        neovim-develop
    ];

    home-manager.users.sice = import ./home.nix;
}

