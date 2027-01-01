{self, inputs, config, lib, pkgs, ... }: {
    nix.settings = {
        experimental-features = [ "nix-command" "flakes" ];
        extra-substituters = [
            "https://nix-community.cachix.org?priority=41"
            #"https://cache.nixos-cuda.org?priority=42"
            "https://klozher.cachix.org?priority=50"
        ];
        extra-trusted-public-keys = [
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
            #"cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
            "klozher.cachix.org-1:ohD7Cqxgjj2vLp4m+5vW4x4TVn0C2LVk6qeCZ7faEm8="
        ];
        flake-registry = "";
    };
    nixpkgs.config.allowUnfree = true;

    nix.registry = lib.mapAttrs (name: value: { flake = value; }) inputs;
    system.extraDependencies = let
        collectFlakeInputs = input: [ input ] ++ builtins.concatMap collectFlakeInputs (builtins.attrValues (input.inputs or {}));
    in builtins.concatMap collectFlakeInputs (builtins.attrValues inputs);

    time.timeZone = "Asia/Shanghai";

    services.openssh.enable = true;
    services.openssh.startWhenNeeded = true;
    services.openssh.settings.PasswordAuthentication = false;

    #TODO:
    services.resolved.enable = true;

    networking.nftables.enable = true;

    networking.firewall = {
        allowedUDPPorts = [ 5353 ];
    };

    users.mutableUsers = false;
    users.users.sice = {
        uid = 1000;
        linger = true;
        createHome = true;
        isNormalUser = true;
        extraGroups = [ "wheel" "samba" "libvirtd" "cdrom" "input" "networkmanager" ];
        openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPPr8P8HoWx5U16EvZZ6QdlxnnZ0QYBg1UFO8wr9pwTs sice@gurren"
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG0bzqib802Y+PQ0ss0irr4dFE/Plpns8pMhKnfgAK04 sice@t50"
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOPtHsNZjivWUit3CWaoM1Z/36zg1BKeJhv5pufVzmIP sice@pipa"
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF7eR3TMICXrbCIoUtzHPOvSFu/iKvKMQThfS9+pj5VX sice@giga"
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJV2gos20uFOdj3c7WEi7w80/x6+yezuQPo1o+MaF1J6 sice@lagann"
        ];
    };

    programs.git.enable = true;
    programs.nix-ld.enable = true;
    programs.nh = {
        enable = true;
        flake = "/home/sice/.config/nixos";
        clean = {
            enable = true;
            dates = "daily";
            extraArgs = "--keep-since 14d --keep 3 --optimise";
        };
    };

    environment.systemPackages = with pkgs; [
        eza
        unzip
        unar
        lsof
    ];

    environment.etc."nixos-current".source = self;
}

