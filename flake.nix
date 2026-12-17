{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem =
        { pkgs, self', ... }:
        let
          varodd = pkgs.callPackage ./nix/package.nix {
            nodejs = pkgs.nodejs_26;
            pnpm = pkgs.pnpm_12;
          };
        in
        {
          packages.default = varodd.package;

          checks = {
            build = self'.packages.default;
            tests = varodd.tests;
          };

          devShells.default = pkgs.mkShell {
            packages = [
              pkgs.nodejs_26
              pkgs.pnpm_12
            ];
          };
        };
    };
}
