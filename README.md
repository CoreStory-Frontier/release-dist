# release-dist

Repository housing official release downloads for CoreStory, an application that turns source code
into searchable, source-grounded intelligence for developers and agents alike.

See the [homepage][corestory-ai] for more.

## Installation

Navigate to the [Releases](https://github.com/CoreStory-Frontier/release-dist/releases) page and
select an artifact suitable for your platform.  A CLI and desktop GUI are available for both Apple
silicon and x86 Linux architectures, and the CLI is available for x86-64 Windows systems as well.

Signed build provenance attestations can be verified using [cosign][cs-verify] for CLI archives and
the accompanying Sigstore bundle.  Desktop applications are signed for their platform's updater, and
on macOS for Gatekeeper as well.  The macOS app is signed with an Apple Developer ID certificate and
notarized by Apple.

### Nix

Alternatively, Nix users can get the CLI from this repository's flake outputs.
<details>
  <summary>As a package</summary>

  ```nix
  {
    inputs.corestory.url = "github:CoreStory-Frontier/release-dist";
    outputs = { corestory, ... }: {
      packages.x86_64-linux.corestory = corestory.packages.x86_64-linux.default;
    };
  }
  ```
</details>

<details>
  <summary>As an overlay</summary>

  ```nix
  {
    inputs = {
      corestory.url = "github:CoreStory-Frontier/release-dist";
      corestory.inputs.nixpkgs.follows = "nixpkgs";
      nixpkgs.url = "nixpkgs/nixos-unstable";
    };
    outputs = { corestory, nixpkgs, ... }: {
      nixosConfigurations.example = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ lib, pkgs, ... }: {
            nixpkgs = {
              overlays = [ corestory.overlays.default ];

              # corestory-cli is distributed with an unfree license:
              config.allowUnfreePredicate = pkg:
                builtins.elem (lib.getName pkg) [ "corestory-cli" ];
            };
            environment.systemPackages = [
              pkgs.corestory-cli
            ];
          })
        ];
      };
    };
  }
  ```
</details>

## Support

Please report any problem with installation, download, or use by opening an
[issue](https://github.com/CoreStory-Frontier/release-dist/issues/new).  Be sure to include the
release version, platform, and any relevant error output.

## License

Use of CoreStory is subject to the terms supplied with the release.  Public availability of
downloads does not grant an open-source license.

[corestory-ai]: https://corestory.ai/research/v3-benchmarks
[cs-verify]: https://docs.sigstore.dev/cosign/verifying/verify/
