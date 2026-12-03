{ lib, rustPlatform, pkgs, ... }:
rustPlatform.buildRustPackage {
  name = "mensa-upb-api";
  src = ./.;
  cargoLock.lockFile = ./Cargo.lock;

  nativeBuildInputs = with pkgs; [
    pkg-config
  ];

  buildInputs = with pkgs; [
    zstd
  ];

  meta = {
    mainProgram = "mensa-upb-api";
    description = "Tools for fetching the API of the canteens of Paderborn University and exposing it as a more user-friendly API";
    license = lib.licenses.mit;
  };
}
