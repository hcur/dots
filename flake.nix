{
  description = "$home";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    nur.url = "github:nix-community/NUR";

    nixarr.url = "github:nix-media-server/nixarr";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nix-cachyos-kernel,
    nur,
    nixarr,
    sops-nix,
    ...
  }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [
          nur.overlays.default
          nix-cachyos-kernel.overlays.default  
        ];
      };
    in {
      packages.${system}.home-manager =
        home-manager.packages.${system}.home-manager;

      homeConfigurations."hc" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit inputs; };

        modules = [ ./home.nix ];
      };

      nixosConfigurations = {
	      "songbird" = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };

          modules = [
            { nixpkgs.pkgs = pkgs; }
            ./nix/hw/songbird.nix
            ./nix/hosts/songbird.nix
          ];
	      };

        "nest" = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };

          modules = [
            { nixpkgs.pkgs = pkgs; }
            nixarr.nixosModules.default
            sops-nix.nixosModules.sops

            ./nix/hw/nest.nix
            ./nix/hosts/nest.nix

            ./nix/modules/beszel-agent.nix
            ./nix/modules/beszel-hub.nix
            ./nix/modules/sure/sure.nix
            ./nix/modules/passthru.nix
            ./nix/modules/calibre-web.nix
          ];
        };
      };
    };
}
