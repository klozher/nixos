{lib, config, ...}: let
    optionPaths = {
        "services.podman" = {
            dirs = [".local/share/containers"];
        };
        "services.kdeconnect" = {
            dirs = [".config/kdeconnect"];
        };
    };

    isOptOn = cfg: path: let
        parts = if builtins.isList path then path else lib.splitString "." path;
    in
        (lib.attrByPath parts false cfg) == true ||
        (lib.attrByPath (parts ++ ["enable"]) false cfg);
in {
    home-manager.sharedModules = [({lib, config, ...}:{
        klozher.persist =
            lib.zipAttrsWith (_name: values: lib.flatten values)
            (builtins.attrValues (lib.filterAttrs (name: _: isOptOn config name) optionPaths));
    })];
}
