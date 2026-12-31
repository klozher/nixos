{self, ... }:
{
    imports = with self.nixosModules; [
        ./hardware.nix
        agenix
        desktop-plasma
        neovim
    ];

    home-manager.users.sice = import ./home.nix;
}

