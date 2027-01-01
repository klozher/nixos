{ config, lib, inputs, ... }: let
    cfg = config.klozher.persist;
in {
    imports = [
        inputs.impermanence.nixosModules.impermanence
        ./_base.nix
        ./_apps.nix
        ./_nixosOptions.nix
        ./_homeOptions.nix
    ];
    options.klozher.persist = {
        enable = lib.mkEnableOption "Enable Persistant Mount";
        device = lib.mkOption {
            type = lib.types.nonEmptyStr;
            description = "Persist Device";
        };
        fsType = lib.mkOption {
            type = lib.types.nonEmptyStr;
            description = "Filesystem Type";
        };
        nixMountOptions = lib.mkOption {
            type = lib.types.nonEmptyListOf lib.types.nonEmptyStr;
            description = "/nix Mount Options";
        };
        persistMountOptions = lib.mkOption {
            type = lib.types.nonEmptyListOf lib.types.nonEmptyStr;
            description = "persist Mount Options";
        };
        persistPath = lib.mkOption {
            type = lib.types.nonEmptyStr;
            default = "/persist";
            description = "Location to store persist data";
        };
        systemFiles = lib.mkOption {
            type = lib.types.listOf lib.types.nonEmptyStr;
        };
        systemDirs = lib.mkOption {
            type = lib.types.listOf lib.types.nonEmptyStr;
        };
        homeFiles = lib.mkOption {
            type = lib.types.listOf lib.types.nonEmptyStr;
        };
        homeDirs = lib.mkOption {
            type = lib.types.listOf lib.types.nonEmptyStr;
        };
    };
    config = lib.mkIf cfg.enable {
        fileSystems = {
            "/nix" = {
                inherit (cfg) device fsType;
                options = cfg.nixMountOptions;
            };
            "${cfg.persistPath}" = {
                inherit (cfg) device fsType;
                options = cfg.persistMountOptions;
                neededForBoot = true;
            };
        };
        environment.persistence."${cfg.persistPath}" = {
            enable = true;
            hideMounts = true;
            files = lib.unique cfg.systemFiles;
            directories = lib.unique cfg.systemDirs;
        };
        home-manager.sharedModules = [({lib, config, ...}: {
            options.klozher.persist = {
                files = lib.mkOption {
                    type = lib.types.listOf lib.types.nonEmptyStr;
                };
                dirs = lib.mkOption {
                    type = lib.types.listOf lib.types.nonEmptyStr;
                };
            };
            config.home.persistence."${cfg.persistPath}" = {
                files = lib.unique (cfg.homeFiles ++ config.klozher.persist.files);
                directories = lib.unique (cfg.homeDirs ++ config.klozher.persist.dirs);
            };
        })];

    };
}

