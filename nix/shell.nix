{ self', pkgs, ... }:
let
  inherit (self'.legacyPackages) cspkgs;
in
{
  devShells = {
    default =
      with pkgs;
      mkShell {
        packages = [
          cspkgs.version-json
          nixd
          nixfmt-rs
          nix-output-monitor
        ];
      };
  };
}
