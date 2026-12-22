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
          jdk = pkgs."jdk21";
        in
        {
          devShells.default = pkgs.mkShellNoCC {
            packages = [
              jdk
              (pkgs.maven.override { jdk_headless = jdk; })
              (pkgs.gradle.override { java = jdk; })
            ];
            # Nix sets SOURCE_DATE_EPOCH to 1980-01-01 by default, which is rejected
            # by maven-javadoc-plugin >= 3.12 when building the javadoc archive.
            shellHook = ''
              unset SOURCE_DATE_EPOCH
            '';
          };
        };
    };
}
