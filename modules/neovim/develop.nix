
{self, inputs, config, pkgs, lib, ... }: {
    programs.nixvim = {
        plugins = {
            lsp = {
                enable = true;
                servers = {
                    bashls.enable = true;
                    clangd.enable = true;
                    nixd.enable = true;
                    pylsp.enable = true;
                };
            };
            fidget.enable = true;
            trouble.enable = true;
            treesitter = {
                enable = true;
                nixGrammars = true;
                settings = {
                    highlight.enable = true;
                    indent.enable = true;
                };
            };
            treesitter-context = {
                enable = true;
                settings = { max_lines = 2; };
            };
            rainbow-delimiters.enable = true;
            grug-far.enable = true;
        };
        extraPackages = [
            pkgs.ast-grep
        ];
    };
}

