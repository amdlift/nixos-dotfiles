{
  den.aspects.k3s.nixos = { pkgs, ... }: {
    services.k3s = {
      enable = true;
    };

    networking.firewall.allowedTCPPorts = [
      6443
      80
      443
    ];
    environment.systemPackages = with pkgs; [
      kubectl
      kubernetes-helm
    ];
  };
}
