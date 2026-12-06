{
  git,
  sops,
  openssl,
  writeShellApplication,
}:
writeShellApplication {
  name = "github-output";
  runtimeInputs = [
    git
    openssl
    sops
  ];
  text = ''
    set -eou pipefail
    prj="$(git rev-parse --show-toplevel)"
    x=$(sops decrypt --extract "[\"app_client_id\"]" "$prj/secrets/default.yaml")
    y=$(sops decrypt --extract "[\"app_private_key\"]" "$prj/secrets/default.yaml")
    while IFS= read -r l; do
      [ -n "$l" ] && echo "::add-mask::$l"
    done <<<"$y"
    delim=$(openssl rand -hex 16)
    set +u
    {
      echo "client_id=$x"
      echo "private_key<<$delim"
      echo "$y"
      echo "$delim"
    } >>"$GITHUB_OUTPUT"
  '';
}
