{
  curl,
  jq,
  writeShellApplication,
}:
let
  url = "https://github.com/CoreStory-Frontier/release-dist/releases/latest/download/cli.json";
in
writeShellApplication {
  name = "version-json";
  runtimeInputs = [
    curl
    jq
  ];
  text = ''
    if [[ $# -gt 1 ]]; then
      echo "usage: version-json [out]" >&2
      exit 64
    fi
    out=''${1:-nix/pkgs/corestory-cli/version.json}

    curl -fsSL "${url}" | jq '{
      version,
      platforms: {
        "aarch64-darwin": .platforms."darwin-aarch64",
        "x86_64-linux": .platforms."linux-x86_64"
      } | map_values({ url, sha256: .signature })
    }' > "$out"
  '';
}
