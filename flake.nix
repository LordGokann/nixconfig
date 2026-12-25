{
  description = "LEAVE ALL FOR NIX";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    hyprland = { url = "github:hyprwm/Hyprland"; inputs.nixpkgs.follows = "nixpkgs"; };
    home-manager = { url = "github:nix-community/home-manager"; inputs.nixpkgs.follows = "nixpkgs"; };

  };

  outputs = {nixpkgs, hyprland, home-manager, ...}@inputs: {
    
    nixosConfigurations."bumblebee" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };

      modules = [
        ./hosts/bumblebee
        
        home-manager.nixosModules.home-manager {      
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.gokann = import ./users/gokann/home.nix;
          home-manager.extraSpecialArgs = inputs;
        }

      ];
    };

  };
}