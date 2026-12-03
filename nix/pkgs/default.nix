{ callPackage, ... }:
{
  corestory-cli = callPackage ./corestory-cli/package.nix { };
  download = callPackage ./download/package.nix { };
  github-output = callPackage ./github-output/package.nix { };
  latest-json = callPackage ./latest-json/package.nix { };
  version-json = callPackage ./version-json/package.nix { };
}
