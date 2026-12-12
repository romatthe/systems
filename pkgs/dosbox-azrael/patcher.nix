{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  python3,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "azrael-patcher";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "romatthe";
    repo = "azrael-patcher";
    rev = "919ae2b896bc238914e841c29624b40fb9cb36f9";
    hash = "sha256-+wK2khUGRgVfAzdwLK8XUGuLaJuvNlPRKDd9QqAwM7Y=";
  };

  buildInputs = [ python3 ];

  installPhase = ''
    runHook preInstall

    install -Dm755 azrael_patch.py $out/bin/azrael-patcher
    patchShebangs --host $out/bin/azrael-patcher

    runHook postInstall
  '';

  doInstallCheck = false;

  meta = {
    description = "Friendly patcher for fixing some control quirks of the 1996 DOS game 'Azrael's Tear'";
    homepage = "https://github.com/romatthe/azrael-patcher";
    license = lib.licenses.mit;
    mainProgram = "azrael-patcher";
  };
})