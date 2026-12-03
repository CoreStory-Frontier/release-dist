{
  lib,
  stdenvNoCC,
  fetchurl,
}:
let
  inherit (stdenvNoCC.hostPlatform) isDarwin isLinux system;

  release = lib.importJSON ./version.json;

  platform =
    if isLinux then
      release.platforms.x86_64-linux
    else if isDarwin then
      release.platforms.aarch64-darwin
    else
      throw "corestory-cli: unsupported platform ${system}";
in
stdenvNoCC.mkDerivation {
  pname = "corestory-cli";
  inherit (release) version;

  src = fetchurl {
    inherit (platform) url sha256;
  };

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -Dm755 bin/corestory "$out/bin/corestory"
    runHook postInstall
  '';

  meta = {
    description = "CoreStory command-line interface";
    homepage = "https://github.com/CoreStory-Frontier/release-dist";
    license = lib.licenses.unfree;
    mainProgram = "corestory";
    platforms = [
      "aarch64-darwin"
      "x86_64-linux"
    ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
