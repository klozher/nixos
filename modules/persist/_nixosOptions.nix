{lib, config, ...}: let
    optionPaths = {
        "services.openssh" = {
            systemFiles = [
                "/etc/ssh/ssh_host_rsa_key"
                "/etc/ssh/ssh_host_rsa_key.pub"
                "/etc/ssh/ssh_host_ed25519_key"
                "/etc/ssh/ssh_host_ed25519_key.pub"
            ];
            homeDirs = [ ".ssh" ];
        };
        "hardware.alsa.enablePersistence" = {
            systemDirs = [ "/var/lib/alsa" ];
        };
        "services.flatpak" = {
            systemDirs = [ "/var/lib/flatpak" ];
            homeDirs = [ ".local/share/flatpak" ".var/app" ];
        };
        "services.pulseaudio" = {
            homeDirs = [ ".config/pulse" ];
        };
        "services.pipewire" = {
            homeDirs = [ ".local/state/wireplumber" ];
        };
        "hardware.bluetooth" = {
            systemDirs = [ "/var/lib/bluetooth" ];
        };
        "networking.networkmanager" = {
            systemDirs = [ "/etc/NetworkManager/system-connections" ];
        };
        "networking.wireless.iwd" = {
            systemDirs = [ "/var/lib/iwd" ];
        };
        "services.samba" = {
            systemDirs = [ "/var/lib/samba" ];
        };
        "programs.dconf" = {
            homeDirs = [".config/dconf"];
        };
        "programs.steam" = {
            homeDirs = [".steam" ".local/share/Steam"];
        };
        "virtualisation.waydroid" = {
            systemDirs = [ "/var/lib/waydroid" ];
            homeDirs = [".local/share/waydroid"];
        };
        "programs.coolercontrol" = {
            systemDirs = [ "/etc/coolercontrol" ];
            homeDirs = [".config/org.coolercontrol.CoolerControl"];
        };
        "hardware.openrazer" = {
            homeDirs = [".config/openrazer"];
        };
        "services.mihomo" = {
            systemDirs = [ "/etc/mihomo" ];
        };
        "services.wivrn" = {
            homeDirs = [".config/wivrn"];
        };
        "services.fwupd" = {
            systemDirs = ["/var/lib/fwupd"];
        };
        "services.ollama" = {
            systemDirs = ["/var/lib/private/ollama"];
        };
    };

    isOptOn = cfg: path: let
        parts = if builtins.isList path then path else lib.splitString "." path;
    in
        (lib.attrByPath parts false cfg) == true ||
        (lib.attrByPath (parts ++ ["enable"]) false cfg);
in {
    klozher.persist =
        lib.zipAttrsWith (_name: values: lib.flatten values)
        (builtins.attrValues (lib.filterAttrs (name: _: isOptOn config name) optionPaths));
}
