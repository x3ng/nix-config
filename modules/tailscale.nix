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
}
