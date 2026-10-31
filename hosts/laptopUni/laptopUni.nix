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

  networking.hostName = "laptopUni";

  # Intel-GPU früh laden (Plymouth/Display-Init auf diesem Laptop).
  boot.initrd.availableKernelModules = lib.mkBefore ["i915"];

  services.gns3-server = {
    enable = true;
    dynamips.enable = true;
    ubridge.enable = true;
    vpcs.enable = true;
  };

  environment.systemPackages = with pkgs; [
    rnote
    libinput
    libwacom
    python3
    python3Packages.pip
    vlc
  ];

  services.xserver.wacom.enable = false;

# Aktiviere stattdessen den OpenTabletDriver
  hardware.opentabletdriver.enable = true;
  hardware.opentabletdriver.daemon.enable = true;


  services.tailscale.enable = true;
}
