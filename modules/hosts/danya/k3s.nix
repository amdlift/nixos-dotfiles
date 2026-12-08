{ den, ... }: {
  den.aspects.danya._.k3s = {
    includes = [
      den.aspects.k3s
    ];

    nixos = {
      services.k3s = {
        role = "server";
      };
    };
  };
}
