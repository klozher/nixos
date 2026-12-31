{lib, ...}:
let
    # scan ../modules into nixosModules
    # _xxx and .xxx are omitted
    # default -> modules/default.nix
    # foo -> modules/foo/default.nix
    # neovim -> modules/neovim.nix
    # desktop-plasma -> modules/desktop/plasma.nix
    # NOTE: Name collisions are NOT handled
    scan = currentDir: prefix: let
        entries = builtins.readDir currentDir;
    in
        if entries ? "default.nix" then
            if prefix == "" then {"default" = import currentDir;}
            else {"${lib.removeSuffix "-" prefix}" = import currentDir;}
        else
            lib.concatMapAttrs (name: type:
                let
                    attrName = "${prefix}${lib.removeSuffix ".nix" name}";
                in
                    if builtins.match "^[\\._].*$" name != null then
                        {}
                    else if type == "regular" && lib.hasSuffix ".nix" name then
                        {"${attrName}" = import (currentDir + "/${name}");}
                    else if type == "directory" then
                        scan (currentDir + "/${name}") "${attrName}-"
                    else
                        {}
            ) entries;
in {
    flake.nixosModules = scan ../modules "";
}

