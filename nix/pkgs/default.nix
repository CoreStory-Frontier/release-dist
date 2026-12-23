{ pkgs, ... }:
{
  legacyPackages.cspkgs = {
    download = pkgs.callPackage ./download/package.nix { };
    github-output = pkgs.callPackage ./github-output/package.nix { };
    latest-json = pkgs.callPackage ./latest-json/package.nix { };
    version-json = pkgs.callPackage ./version-json/package.nix { };
  };
}
