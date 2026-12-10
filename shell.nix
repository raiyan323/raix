{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    # Rust
    rustc
    cargo

    # Build tools
    pkg-config
    gcc

    # GTK4
    gtk4
    gtk4-layer-shell
    glib
    gobject-introspection
    cairo
    pango
    gdk-pixbuf
    graphene

    # Wayland
    wayland
  ];
  shellHook = ''
    export PKG_CONFIG_PATH="${pkgs.lib.makeSearchPath "lib/pkgconfig" [
      pkgs.gtk4.dev
      pkgs.glib.dev
      pkgs.cairo.dev
      pkgs.pango.dev
      pkgs.gdk-pixbuf.dev
      pkgs.graphene.dev
    ]}:$PKG_CONFIG_PATH"
  '';
}
