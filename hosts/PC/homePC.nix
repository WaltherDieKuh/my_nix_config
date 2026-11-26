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

  # AMD-GPU: Mesa (inkl. 32-Bit für Steam/Proton). Bewusst hier und nicht in
  # hardware-configuration.nix, weil die Datei neu generiert wird.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  # amdgpu früh im initrd laden, damit Plymouth auf dem richtigen Output läuft.
  hardware.amdgpu.initrd.enable = true;

  # Keine Swap-Partition: komprimierter Swap im RAM.
  zramSwap.enable = true;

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
