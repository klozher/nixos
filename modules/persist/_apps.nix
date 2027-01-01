{lib, config, ...}: let
    # name -> .config/name
    xdgPkgs = [
        "git"
        "zsh"
        "mpv"
        "heroic"
        "jellyfin-mpv-shim"
        "clash-nyanpasu"
        "obs-studio"
        "wayvr"
    ];
    # name -> {custom paths}
    customPkgs = {
        firefox = { homeDirs = [".config/mozilla" ".cache/mozilla"]; };
        wechat = { homeDirs = ".xwechat"; };
        qq = { homeDirs = ".config/QQ"; };
        eden = { homeDirs = ".local/share/eden"; };
        umu-launcher = { homeDirs = ".local/share/umu"; };
        anki = { homeDirs = ".local/shareAnki2"; };
        vscode = { homeDirs = [".vscode" ".config/Code" ]; };
    };

    systemPackages = config.environment.systemPackages;
    homePackages = config.home-manager.users.sice.home.packages;

    installedPkgs = builtins.listToAttrs(map (pkg: {
        name = let
            rawName = lib.getName pkg;
            noPrefix = lib.removePrefix "wrapped-" rawName;
            noSuffix = lib.removeSuffix "-wrapped" noPrefix;
            name = noSuffix;
        in name;
        value = true;
    }) (systemPackages ++ homePackages));

    hasPkg = pkgName: installedPkgs ? ${pkgName};
    nameToAttr = name: {
        homeDirs = ".config/${name}";
    };
    xdgPaths = map nameToAttr (builtins.filter hasPkg xdgPkgs);

    hasPkgAttr = pkgName: _: installedPkgs ? ${pkgName};
    customPaths = builtins.attrValues (lib.filterAttrs hasPkgAttr customPkgs);

    merged = lib.zipAttrsWith (_name: values: lib.flatten values) (xdgPaths ++ customPaths);
in {
    klozher.persist = {
        homeDirs = merged.homeDirs or [];
        homeFiles = merged.homeFiles or [];
        systemDirs = merged.systemDirs or [];
        systemFiles = merged.systemFiles or [];
    };
}
