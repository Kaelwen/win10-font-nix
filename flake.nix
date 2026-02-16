{
  description = "给office提供字体的nix仓库";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      perSystem =
        {
          config,
          pkgs,

          ...
        }:
        {
          packages.win10-font = pkgs.stdenv.mkDerivation {
            pname = "win10-font";
            version = "1.0";
            src = ./fonts;
            installPhase = ''
              mkdir -p $out/share/fonts
              find -type f \( -name "*.ttf" -o -name "*.otf" -o -name "*.ttc" \) -exec cp {} $out/share/fonts/ \;
            '';
            meta = with pkgs.lib; {
              description = "Windows 10 font collection";
              license = licenses.ofl;
              platforms = platforms.all;
            };
          };
          packages.default = config.packages.win10-font;
        };
    };
}
