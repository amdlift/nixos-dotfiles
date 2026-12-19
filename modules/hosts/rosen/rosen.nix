{ den, ... }: {
  den.aspects.rosen = {
    includes = with den.aspects; [
      network-manager
      podman
      ssh
      usb
    ];

    nixos = { lib, ... }: {
      imports = [ ./_hardware.nix ];

      boot.loader.grub.enable = false;
      boot.loader.generic-extlinux-compatible.enable = true;

      hardware.enableAllHardware = true;
      hardware.enableRedistributableFirmware = true;

      time.timeZone = "America/Chicago";

      system.stateVersion = lib.mkForce "27.05";
    };
  };
}
