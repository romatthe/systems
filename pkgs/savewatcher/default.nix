{ lib
, fetchFromGitHub
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "savewatcher";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "romatthe";
    repo = "savewatcher";
    rev = "v${version}";
    hash = "sha256-V1d9hLEEOr0KKysu48+qJH+9+hvTHpjSeZ7alctgt9g=";
  };

  cargoHash = "sha256-I6GZ/bv5az67wA/TS6xDK3E+OWEeY/j06FXs/91o3Kk=";

  meta = with lib; {
    description = "Timestamped backups of DOS game save files";
    homepage = "https://github.com/romatthe/savewatcher";
    license = licenses.mit;
    mainProgram = "savewatch";
    platforms = platforms.linux;
  };
}
