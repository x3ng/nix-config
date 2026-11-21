{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  xdg.portal.xdgOpenUsePortal = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
  ];
  xdg.portal.config.hyprland = {
    default = [
      "hyprland"
      "gtk"
    ];
  };
  programs.dconf.enable = true;

  services.gvfs.enable = true;

  # Install the runtime and system integration; appearance policy stays in nullshell.
  programs.nullshell = {
    enable = true;
    appearance.portal.enable = true;
    greeter.enable = true;
    greeter.appearance.sourceUser = "xen";
  };

  # Bind the optional monitor helper to the graphical session that starts it.
  systemd.user.services.hyprmoncfgd = {
    overrideStrategy = "asDropin";
    partOf = [ "graphical-session.target" ];
  };

  services = {
    logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "lock";
      HandlePowerKey = "suspend";
    };
  };

  environment.systemPackages = with pkgs; [
    # Hyprland-session components; keep these with the optional compositor module.
    hyprmoncfg

    # Toolkit appearance settings for this session without a desktop control center.
    nwg-look
    qt6Packages.qt6ct
    # Qt Widgets style; select Breeze in qt6ct after installation.
    kdePackages.breeze

    # Screenshot and clipboard commands used by the Hyprland bindings/startup.
    grim
    slurp
    satty
    wl-clipboard
    clipse

    # Desktop controls and removable-media automount for this session.
    brightnessctl
    playerctl
    pavucontrol
    udiskie

    # Standalone archive manager.
    xarchiver

    # Session-wide appearance assets are also available to the greeter.
    bibata-cursors
    papirus-icon-theme
  ];
}
