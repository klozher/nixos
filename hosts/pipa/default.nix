{self, pkgs, ...}:
{
    imports = with self.nixosModules; [
        ./hardware.nix
        cn-settings
        agenix
        desktop-gnome
        obsidian
        neovim-develop
        ai
    ];

    home-manager.users.sice = import ./home.nix;
    virtualisation.waydroid.enable = true;
    services.tlp.enable = true;
    services.tlp.pd.enable = true;
    services.power-profiles-daemon.enable = false;

    environment.sessionVariables = {
        XDG_DATA_DIRS = [ "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" ];
    };
}

