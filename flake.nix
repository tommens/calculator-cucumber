{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    inputs@{ ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      perSystem =
        { pkgs, ... }:
        let
          jdk = pkgs."jdk25";
        in
        {
          devShells.default = pkgs.mkShellNoCC {
            packages = [
              jdk
              (pkgs.maven.override { jdk_headless = jdk; })
            ];
            # Nix sets SOURCE_DATE_EPOCH to 1980-01-01 by default, which is rejected
            # by maven-javadoc-plugin >= 3.12 when building the javadoc archive.
            # If LANG is not set (e.g. on macOS when only LC_CTYPE is set by the terminal),
            # bash >= 5.3 warns "setlocale: LC_COLLATE: cannot change locale".
            # Use a default UTF-8 locale in that case, but keep the user's LANG if it is set.
            shellHook = ''
              unset SOURCE_DATE_EPOCH
              export LANG="''${LANG:-en_US.UTF-8}"
            '';
          };
        };
    };
}
