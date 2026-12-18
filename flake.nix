{
  description = "Base flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    plasma-manager.url = "github:nix-community/plasma-manager/trunk";
    pods.url = "github:superultrainc/pods/v1.0.7";
    # maccel.url = "github:Gnarus-G/maccel";
    # temporary replacement maccel
    maccel.url = "github:chrisheib/maccel/fix/nixos-kernel-module-install";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    nixvim.url = "github:nix-community/nixvim";
    nixcord.url = "github:FlameFlag/nixcord";
    codex-cli-nix.url = "github:sadjow/codex-cli-nix";
    claude-code-nix.url = "github:sadjow/claude-code-nix";
  };

  outputs = { nixpkgs, home-manager, plasma-manager, maccel, spicetify-nix, nixvim, nixcord, codex-cli-nix, claude-code-nix, ... } @inputs:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { 
      inherit system; 
      config.allowUnfree = true; 
    };
    modules = import ./modules;
  in
  {
    nixosConfigurations.sulya-linux = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./nixos.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.sulya = { 
            imports = [ 
              ./home-manager.nix
              spicetify-nix.homeManagerModules.default
              nixcord.homeModules.nixcord
            ] 
            ++ modules.hmModules;
          };
          home-manager.sharedModules = [ plasma-manager.homeModules.plasma-manager ];
        }
        maccel.nixosModules.default
        nixvim.nixosModules.nixvim
      ]
      ++ modules.nixosModules;
    };

    devShells.${system} = import ./devshells {
      inherit pkgs;
    };
  };
}
