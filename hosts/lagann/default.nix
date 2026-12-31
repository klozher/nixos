{self, ...}:
{
    imports = with self.nixosModules; [
        ./hardware.nix
        agenix
        desktop-hyprland
        neovim
        obsidian
        ai
    ];

    home-manager.users.sice = import ./home.nix;
    services.displayManager.ly.enable = true;
}

