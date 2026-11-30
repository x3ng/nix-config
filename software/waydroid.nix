{ pkgs, ... }:

{
  virtualisation.waydroid.enable = true;
  # The host kernel lacks the ip_tables module used by iptables-legacy.
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

  environment.systemPackages = [ pkgs.wl-clipboard ];
}
