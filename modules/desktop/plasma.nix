{inputs, pkgs, ...}:
{
    imports = [
        ./_base.nix
    ];
    klozher.persist = {
        homeFiles = [
            ".config/yakuakerc"
            ".config/kwinoutputconfig.json"
            ".local/share/user-places.xbel"
        ];
    };
    services.displayManager = {
        enable = true;
        plasma-login-manager.enable = true;
        defaultSession = "plasma";
    };
    services.desktopManager.plasma6.enable = true;
    fonts = {
        enableDefaultPackages = true;
        packages = with pkgs; [ sarasa-gothic ];
        fontconfig = {
            defaultFonts = {
                monospace = [ "Sarasa Mono CL" ];
            };
        };
    };
    environment.systemPackages = [(
        pkgs.makeAutostartItem {
            name = "org.kde.yakuake";
            package = pkgs.kdePackages.yakuake;
        }
    ) pkgs.kdePackages.yakuake ];
    home-manager.sharedModules = [
        inputs.plasma-manager.homeModules.plasma-manager
        ({lib, config, osConfig, pkgs, ...}: {
            services.kdeconnect = {
                enable = true;
            };
        })
    ];
}

