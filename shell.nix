{ pkgs ? import <nixpkgs> {} } :
pkgs.mkShell {
  buildInputs = [
    pkgs.gnumake
    pkgs.scryer-prolog
    pkgs.swi-prolog
  ];
}

