{
  description = "A very basic flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };
  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };

  in
  {
    devShells.${system}.default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        clang-tools
        cmake
      ];
    };
    packages.${system} = rec {
      autospace = pkgs.stdenv.mkDerivation {
        pname = "autospace";
        version = "0.1.0";
        src = ./.;
        nativeBuildInputs = with pkgs; [
          cmake
          extra-cmake-modules
          pkg-config
          gettext
          zstd
        ];
        buildInputs = with pkgs; [
          pkgs.fcitx5
        ];
      };

      fcitx5 = (pkgs.kdePackages.fcitx5-with-addons.overrideAttrs (old: {
        patches = old.patches or [] ++ [./myfcitx5.patch];
      })).override {
        addons = [autospace];
      };
    };
  };
}
