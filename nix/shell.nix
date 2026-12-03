{ pkgs, ... }:
let
  cspkgs = pkgs.callPackage ./pkgs { };
in
{
  devShells = {
    default =
      with pkgs;
      mkShell {
        packages = [
          cspkgs.version-json
          nixd
          nix-output-monitor
        ];
      };
  };
}
