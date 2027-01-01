{config, lib, inputs, ... }: {
    klozher.persist = {
        systemFiles = [
            "/etc/machine-id"
        ];
        systemDirs = [
            "/etc/nixos"
            "/var/log"
            "/var/lib/nixos"
            "/var/lib/kodi"
            "/var/lib/containers"
            "/var/lib/systemd/timers"
        ];
        homeFiles = [];
        homeDirs = [
            "Desktop"
            "Downloads"
            "Documents"
            "Games"
            ".local/share/applications"
            "projects"
            "containers"
            ".config/nixos"
        ];
    };
}
