{
    description = "A very basic flake";
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        flake-parts.url = "github:hercules-ci/flake-parts";
        systems.url = "github:nix-systems/default-linux";
        import-tree.url = "github:denful/import-tree";
        home-manager.url = "github:nix-community/home-manager";
        impermanence.url = "github:nix-community/impermanence";
        plasma-manager.url = "github:nix-community/plasma-manager";
        agenix.url = "github:ryantm/agenix";
        nixvim.url = "github:nix-community/nixvim";
        nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";
        obsidian-extensions.url = "github:karaolidis/nix-obsidian-extensions";
        llm-agents.url = "github:numtide/llm-agents.nix/pull/11101/head";

        # make inputs that depend on other inputs use this flake's version
        home-manager.inputs.nixpkgs.follows = "nixpkgs";

        impermanence.inputs.nixpkgs.follows = "nixpkgs";
        impermanence.inputs.home-manager.follows = "home-manager";

        plasma-manager.inputs.nixpkgs.follows = "nixpkgs";
        plasma-manager.inputs.home-manager.follows = "home-manager";

        agenix.inputs.nixpkgs.follows = "nixpkgs";

        nixvim.inputs.nixpkgs.follows = "nixpkgs";
        nixvim.inputs.flake-parts.follows = "flake-parts";
        nixvim.inputs.systems.follows = "systems";

        nixpkgs-xr.inputs.nixpkgs.follows = "nixpkgs";
        nixpkgs-xr.inputs.systems.follows = "systems";

        obsidian-extensions.inputs.nixpkgs.follows = "nixpkgs";

        llm-agents.inputs.nixpkgs.follows = "nixpkgs";
        llm-agents.inputs.systems.follows = "systems";
        llm-agents.inputs.flake-parts.follows = "flake-parts";
    };

    outputs = {flake-parts, import-tree, ... }@inputs:
        flake-parts.lib.mkFlake { inherit inputs; } (import-tree ./parts);
}



