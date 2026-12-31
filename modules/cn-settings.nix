{lib, ... }: {
    nix.settings.substituters = lib.mkForce [
        "https://mirrors.ustc.edu.cn/nix-channels/store?priority=30"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store?priority=31"
        "https://cache.nixos.org?priority=40"
    ];
}
