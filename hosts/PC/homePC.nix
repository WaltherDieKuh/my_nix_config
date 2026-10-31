{
  config,
  pkgs,
  lib,
  inputs,
  outputs,
  ...
}: {
  imports = [
    ../../common/default.nix
  ];

  networking.hostName = "WillisPC";

  # Dual-Boot mit Windows (separate Festplatten). Bei reinem NixOS-Betrieb
  # können diese beiden Zeilen entfernt werden.
  boot.loader.grub.useOSProber = true;
  time.hardwareClockInLocalTime = true;

  # Netbird kommt über common (Arbeit), Tailscale zusätzlich für private Server.
  services.tailscale.enable = true;

  # Der Alias in home/aliasse.nix zeigt standardmäßig auf laptopUni.
  # Für diesen Host explizit auf das richtige Flake-Attribut zeigen.
  home-manager.users.willi.home.shellAliases = {
    rebuild = lib.mkForce "sudo nixos-rebuild switch --flake /home/willi/my_nix_config#homePC";
  };

  # GNS3, K3b und Docker werden auf dem HomePC aktuell nicht benötigt.
  # Bei Bedarf host-spezifisch wieder ergänzen.
}
