{pkgs, ...}: {
  stylix = {
    # Mit home-manager.useGlobalPkgs darf das HM-Profil keine nixpkgs-Optionen
    # setzen. Stylix' Overlays (nixos-icons, gtksourceview) wuerden genau das
    # tun und die Auswertung mit einer Assertion abbrechen.
    overlays.enable = false;
    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };
  };
}
