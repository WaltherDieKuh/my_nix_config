{
  pkgs,
  ...
}: {
  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    fonts = {
      serif = {
        package = pkgs.fira;
        name = "Fira Serif";
      };

      sansSerif = {
        package = pkgs.fira;
        name = "Fira Sans";
      };

      monospace = {
        package = pkgs.monocraft;
        name = "Monocraft";
      };

      sizes = {
        applications = 10;
        desktop = 12; # Erhöht für bessere Lesbarkeit der Desktop-Oberfläche
        popups = 10;
        terminal = 10;
      };
    };
    polarity = "dark";
    cursor = {
      package = pkgs.apple-cursor;
      name = "macOS";
      size = 24;
    };
    targets.gtk.enable = true; # Stellt sicher, dass das Cursor-Theme für GTK-Apps gesetzt wird
    targets.vscode.enable = false;
    targets.kitty.enable = false; # Kitty hat ein eigenes Catppuccin-Theme
    targets.firefox.profileNames = ["willi"];
  };
}
