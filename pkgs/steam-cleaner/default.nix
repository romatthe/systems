{ lib, fetchFromGitHub, rustPlatform }:

rustPlatform.buildRustPackage rec {
  pname = "steam-cleaner";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "romatthe";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-oq7DpQSrh3gCZtuzL6L9sO6/S8+pJ8L59CF43elww1A=";
  };

  cargoHash = "sha256-FWqVI2NViVyJXntrpOOUEdLItmNJPxHgxCHWf77CJ6w=";

  meta = with lib; {
    license = licenses.mit;
  };
}