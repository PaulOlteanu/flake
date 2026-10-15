{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helix = {
      url = "github:helix-editor/helix/86d7b61520e4bbc58d1d794dae8708e544969642";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-flake = {
      url = "github:sodiboo/niri-flake/a789aa1512a9157d5d3392b27e60621fd0d83438";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    atuin = {
      url = "github:atuinsh/atuin/v18.28.0";
    };
  };

  outputs = {
    nixpkgs,
    home-manager,
    niri-flake,
    atuin,
    ...
  } @ inputs: let
    overlays = [
      (_: prev: {helix = inputs.helix.packages.${prev.stdenv.hostPlatform.system}.helix;})
      atuin.overlays.default
    ];

    mkHome = {
      system,
      modules,
    }:
      home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          inherit system overlays;
          config.allowUnfree = true;
        };

        modules =
          [
            ./home/common.nix
          ]
          ++ modules;

        extraSpecialArgs = {
          inherit inputs;
        };
      };
  in {
    formatter = nixpkgs.lib.genAttrs ["x86_64-linux" "aarch64-darwin"] (
      system: nixpkgs.legacyPackages.${system}.alejandra
    );

    homeConfigurations = {
      "paul@neutron" = mkHome {
        system = "x86_64-linux";
        modules = [
          ./home/neutron.nix
          niri-flake.homeModules.niri
        ];
      };

      "paul@pop-os" = mkHome {
        system = "x86_64-linux";
        modules = [
          ./home/pop-os.nix
        ];
      };

      "paul@antares" = mkHome {
        system = "x86_64-linux";
        modules = [
          ./home/antares.nix
        ];
      };

      "paul@macbook" = mkHome {
        system = "aarch64-darwin";
        modules = [
          ./home/macbook.nix
        ];
      };

      "polteanu@polteanu-cloudflare" = mkHome {
        system = "x86_64-linux";
        modules = [
          ./home/cloudflare.nix
        ];
      };
    };

    nixosConfigurations = {
      neutron = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            nix.settings = {
              substituters = ["https://cosmic.cachix.org/" "https://atuin.cachix.org"];
              trusted-public-keys = [
                "cosmic.cachix.org-1:Dya9IyXD4xdBehWjrkPv6rtxpmMdRel02smYzA85dPE="
                "atuin.cachix.org-1:aNJ8IU+udXIYNtrF+LHH8yIzXqgmva4hVnuHq2REgK0="
              ];
            };
          }
          niri-flake.nixosModules.niri
          ./systems/neutron/configuration.nix
        ];
      };
    };
  };
}
