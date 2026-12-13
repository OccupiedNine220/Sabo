{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  buildInputs = with pkgs; [
    rustc
    cargo
    rust-analyzer
    clippy
    rustfmt
    gcc
    pkg-config
    openssl
    cargo-watch
    cargo-outdated
  ];
  RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
  shellHook = ''
    ${pkgs.rustc}/bin/rustc --version
  '';
}
