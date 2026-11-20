{
#more cache
# /etc/nixos/configuration.nix
  nixConfig = {
      extra-substituters = [
        #"http://binarycache.example.com"
        "https://nix-community.cachix.org"
        "https://cache.nixos.org/"
        "https://cache.nixos-cuda.org"
        "https://cuda-maintainers.cachix.org"
      ];
      extra-trusted-public-keys = [
        #"binarycache.example.com-1:dsafdafDFW123fdasfa123124FADSAD"
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      ];
    };
  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can change the word unstable to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    nixpkgs-prerelease.url = "github:nixos/nixpkgs/release-26.05";
    stud.url = "github:CatPieLeaf/Stud";
};
  
  outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, nixpkgs-prerelease,stud, ... }: {
    # NOTE: 'nixos' is the default hostname
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
       modules = [
          {
            nixpkgs.overlays = [
              (final: prev: {
                unstable = import nixpkgs-unstable {
                   inherit (final) config;
                   inherit (final.stdenv.hostPlatform) system;
                };
               # stud = import stud {
                #  inherit (final) config;
               #   inherit (final.stdenv.hostPlatform) system;	
               # };
               # Stud has no default.nix, only a flake — use its flake outputs:
               stud = inputs.stud.packages.${final.stdenv.hostPlatform.system};
              })
            ];
          }
          ./configuration.nix
        ];
    };
  };
}

