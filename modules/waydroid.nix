{ pkgs, ... }:

{
  virtualisation.waydroid.enable = true;
  # Use the nftables backend so Waydroid can run without legacy ip_tables.
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

  environment.systemPackages = [ pkgs.wl-clipboard ];
}
