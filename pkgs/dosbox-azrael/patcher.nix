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
    rev = "a525b1ba8dc1bd461bf78413dd5e29273060e277";
    hash = "sha256-+ht1hRJfMnRHRV2L5hIMVjjqdZR4zRHf1H7syqbBtao=";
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