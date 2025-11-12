{
  description = "A Raylib project development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };

    raylib-packages = with pkgs; [
      raylib      
      pkgs.libGL
      pkgs.xorg.libX11
    ];

    build_tools = with pkgs; [
      gcc        
      gnumake   
    ];

    test-game = pkgs.stdenv.mkDerivation rec {
      pname = "test-game";
      version = "1.0.0";
      src = self;

      nativeBuildInputs = build_tools;

      buildInputs = with pkgs; [
        raylib-packages
      ];

      installPhase = ''
        make install DESTDIR=$out
      '';
    };

  in {
    defaultPackage.${system} = test-game;

    devShells.${system}.default = pkgs.mkShell {
      packages = build_tools ++ raylib-packages;
      shellHook = ''
        echo "Entering Raylib development shell."
        export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath raylib-packages}:$LD_LIBRARY_PATH
      '';
    };
  };
}
