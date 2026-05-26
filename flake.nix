{
  description = "OCaml Robot";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            gcc
            ocaml
            opam
            ocamlPackages.graphics
            ocamlPackages.findlib
            dune_3
            pkg-config
          ];
        };
      });
}