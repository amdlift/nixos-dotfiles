{ den, inputs, ... }: {
  flake-file.inputs = {
    tmodloader-nix.url = "github:amdlift/tmodloader-nix";
  };

  den.aspects.danya._.tmodloader = {

    includes = [
      (den._.unfree [
        "steamcmd"
        "steam-unwrapped"
      ])
    ];

    nixos = {
      imports = [
        inputs.tmodloader-nix.nixosModules.default
      ];

      services.tmodloader = {
        enable = true;

        sharedMods = {
          recipeBrowser.workshopId = 2619954303;
          bossChecklist.workshopId = 2669644269;
          census.workshopId = 2687866031;
        };

        servers.fargos = {
          enable = true;
          port = 7777;
          openFirewall = true;
          worldName = "Fargo's Returnal!";
          size = "large";
          difficulty = "expert";
          maxPlayers = 8;

          mods = {
            magicStorage.workshopId = 2563309347;
            absoluteAquarian.workshopId = 2908170107;
            fargosSouls.workshopId = 2815540735;
            fargosMusic.workshopId = 2782337219;
            fargosMutant.workshopId = 2570931073;
            daybreak.workshopId = 3478363753;
            fargosBestOfBothWorlds.workshopId = 2802867430;
            oreExcavator.workshopId = 2565639705;
          };
        };
      };
    };
  };
}
