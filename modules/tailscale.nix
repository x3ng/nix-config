{ config, lib, ... }:

{
  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "client";

    # Apply preferences independently of interactive login and stored credentials.
    extraSetFlags = [
      "--accept-dns=false"
    ];
  };

  networking.firewall.interfaces.${config.services.tailscale.interfaceName}.allowedTCPPorts =
    lib.optionals config.services.openssh.enable config.services.openssh.ports;
}
