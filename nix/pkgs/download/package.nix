{
  gh,
  writeShellApplication,
}:
writeShellApplication {
  name = "download";
  runtimeInputs = [ gh ];
  text = ''
    if [[ $# -lt 3 || $# -gt 4 ]]; then
      echo "usage: download <repo> <tag> <dir> [name]" >&2
      exit 64
    fi
    repo=$1
    tag=$2
    dir=$3
    name=''${4:-}

    args=("$tag" -R "$repo" -D "$dir")
    if [[ -n "$name" ]]; then
      args+=(-P "$name")
    fi

    gh release download "''${args[@]}"
    gh release view "$tag" -R "$repo" --json body -q .body > "$dir/../notes.md"
  '';
}
