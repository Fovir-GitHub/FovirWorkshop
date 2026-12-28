{ lib, ... }: {
  networking.networkmanager = {
    enable = true;

    dns = lib.mkForce "default";
  };

  services.unbound.settings.server = {
    interface = [
      "192.168.122.1"
    ];
    access-control = [
      "192.168.122.0/24 allow"
    ];
  };
}
