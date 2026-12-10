{
  description = "Raix GTK4 development shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          cargo
          rustc
          rustfmt
          pkg-config
        ];

        buildInputs = with pkgs; [
          gtk4
          gtk4-layer-shell
          glib
          graphene
          gdk-pixbuf
          pango
          cairo
        ];
      };
    };
}