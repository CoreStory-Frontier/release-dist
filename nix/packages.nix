{ inputs, ... }:
let
  perSystem =
    {
      final,
      system,
      ...
    }:
    {
      overlayAttrs = {
        corestory-cli = final.callPackage ./pkgs/corestory-cli/package.nix { };
      };

      packages =
        let
          pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfreePredicate = p: (inputs.nixpkgs.lib.getName p) == "corestory-cli";
            overlays = [ inputs.self.overlays.default ];
          };

          corestory-cli = pkgs.corestory-cli;
        in
        {
          inherit corestory-cli;
          default = corestory-cli;
        };
    };
in
{
  inherit perSystem;
}
