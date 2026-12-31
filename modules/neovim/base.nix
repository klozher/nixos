{self, inputs, config, pkgs, lib, ... }: {
    imports = [ inputs.nixvim.nixosModules.nixvim ];
    programs.nixvim = {
        enable = true;
        defaultEditor = true;
        nixpkgs.useGlobalPackages = true;
        viAlias = true;
        vimAlias = true;
        colorscheme = "tokyonight";
        colorschemes.tokyonight = {
            enable = true;
        };
        opts = {
            shiftwidth = 4;
            softtabstop = -1;
            expandtab = true;
            list = true;
            wrap = false;
            ignorecase = true;
            smartcase = true;
            number = true;
        };
        plugins = {
            web-devicons.enable = true;
            telescope.enable = true;
            persisted.enable = true;
            persisted.enableTelescope = true;
            lualine.enable = true;
        };
        extraPlugins = [
            pkgs.vimPlugins.focus-nvim
        ];
        extraConfigLua = ''
                require("focus").setup()
                '';
        extraPackages = [
            pkgs.ripgrep
        ];
    };
}

