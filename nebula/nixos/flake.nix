{
  description = "NixOS 26.11 configuration with Flakes and Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";   # nuovo
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ───3rd party sources ─────────────────────────────

    # Sinty Desktop (modules/sinty.nix)
    singularity-desktop.url = "github:mateoalfaro/singularity-flake";

    # ─────────────────────────────────────────────────────────────
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.darkstar = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };                            # nuovo
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.rocco = import ./home.nix;
        }
      ];
    };
  };
}
