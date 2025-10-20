{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
    in {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          ocaml
          dune_3
          opam
          alejandra
          ocamlPackages.ocaml-lsp
          ocamlformat
        ];
        shellHook = ''
          export PATH=$PATH:$(pwd)/_build/install/default/bin
          eval $(opam env)
        '';
      };
    });
}
