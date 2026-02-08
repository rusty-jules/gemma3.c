{
  description = "Build gemma3.c";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };
  
  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem(system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [ openblas ];
          packages = with pkgs; [ gcc gnumake ];
          shellHook = ''
            unset NIX_ENFORCE_NO_NATIVE;
          '';
        };
      }
    );
}
