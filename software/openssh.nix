_:

{
  services.openssh = {
    enable = true;
    # Expose SSH through explicit interface rules such as tailscale0, not LAN/WAN.
    openFirewall = false;
  };
}
