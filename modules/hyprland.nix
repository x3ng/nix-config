{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.displayManager.ly = {
    enable = true;
    x11Support = false;
  };

  programs.nullshell = {
    enable = true;
    appearance.portal.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # Commands used directly by Hyprland, independently of the desktop shell.
    grim
    slurp
    satty
    wl-clipboard
    clipse
    brightnessctl
    playerctl
    udiskie

    nwg-look
    qt6Packages.qt6ct
    kdePackages.breeze
    bibata-cursors
    papirus-icon-theme
    pavucontrol
    xarchiver
  ];
}
