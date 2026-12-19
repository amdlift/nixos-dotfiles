{ den, ... }: {
  # host aspect
  den.aspects.legion5 = {
    # host NixOS configuration
    includes = with den.aspects; [
      bluetooth
      bluetooth._.blueman
      flatpak
      gaming
      ly
      mango
      network-manager
      nvidia
      pipewire
      podman
      ssh
      stylix
      systemd-boot
      unstable
      usb
      zen-browser

      (den._.unfree [
        "claude-code"
        "cuda_cccl"
        "cuda_cudart"
        "cuda_nvcc"
        "libcublas"
      ])
    ];

    provides.aaron.user.extraGroups = [ "dialout" ];

    nixos = { pkgs, ... }: {
      imports = [ ./_hardware.nix ];

      nix.settings.trusted-users = [ "aaron" ];

      # Host packages
      environment.systemPackages = with pkgs; [
        blender
        brightnessctl
        btop-cuda
        claude-code
        distrobox
        eden
        gh
        glab
        grim
        heroic
        jq
        logseq
        ollama-cuda
        pinokio
        podman-compose
        prismlauncher
        qgroundcontrol
        ranger
        rofi
        slurp
        thunderbird
        vscodium
        whipper

        unstable.kdePackages.plasma-bigscreen
        unstable.lightcraft
        unstable.opencode
        unstable.photocraft
        unstable.solidcraft
      ];

      nixpkgs.config.permittedInsecurePackages = [
        "electron-39.8.10"
      ];

      services.flatpak.packages = [
        "org.vinegarhq.Sober"
      ];

      services.displayManager = {
        sessionPackages = [ pkgs.unstable.kdePackages.plasma-bigscreen ];
      };

      services.printing = {
        enable = true;
        drivers = with pkgs; [
          epson-escpr2 # newer EcoTanks
          epson-escpr # fallback; harmless to include both
          gutenprint
        ];
      };

      hardware.printers = {
        ensurePrinters = [
          {
            name = "Canon_Pro9000_MkII";
            location = "Home";
            deviceUri = "usb://Canon/Pro9000II%20series?serial=20382B";
            model = "gutenprint.5.3://bjc-PIXMA-Pro9000mk2/expert";
          }
        ];
        ensureDefaultPrinter = "Canon_Pro9000_MkII";
      };

      # Network printer discovery (for Wi-Fi)
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };

      services.udev.packages = with pkgs; [
        platformio-core.udev
        openocd
      ];

      time.timeZone = "America/Chicago";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Configure keymap in X11
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      # Nvidia config
      services.xserver.videoDrivers = [ "amdgpu" ];
      hardware.nvidia.prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        nvidiaBusId = "PCI:1@0:0:0";
        amdgpuBusId = "PCI:5@0:0:0";
      };

      # Fix screen brightness issue on Legion 5
      boot.kernelParams = [ "amdgpu.backlight=0" ];
    };
  };
}
