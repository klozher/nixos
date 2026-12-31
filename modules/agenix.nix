{inputs, config, pkgs, ...}:
{
    imports = [ inputs.agenix.nixosModules.age ];
    nixpkgs.overlays = [ inputs.agenix.overlays.default ];
    environment.systemPackages = [ pkgs.agenix ];
    age.identityPaths = [
        "/persist/etc/ssh/ssh_host_rsa_key"
        "/persist/etc/ssh/ssh_host_ed25519_key"
    ];
    age.secrets = {
        passwd.file = ../secrets/passwd.age;
        jellyfin.file = ../secrets/jellyfin.age;
        qbittorrent.file = ../secrets/qbittorrent.age;
    };
    users.users.sice.hashedPasswordFile = config.age.secrets.passwd.path;
    home-manager.sharedModules = [
        inputs.agenix.homeManagerModules.default
        ({...}: {
            age.secrets = {
                "aikeys.env".file = ../secrets/aikeys.env.age;
                obsidian-remotely-save.file = ../secrets/obsidian-remotely-save.age;
                obsidian-nutstore-sync.file = ../secrets/obsidian-nutstore-sync.age;
            };
        })
    ];
}

