{ inputs, ... }:
{
  imports = [
    ./ci
    ./packages.nix
    inputs.flake-parts.flakeModules.easyOverlay
  ];

  perSystem.imports = [
    ./pkgs
    ./shell.nix
  ];
}
