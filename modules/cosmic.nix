{ pkgs, ... }:

{

  services = {
    displayManager.cosmic-greeter.enable = true;

    desktopManager.cosmic.enable = true;

    # Optional: better performance with system76 scheduler
    system76-scheduler.enable = true;
  };

  environment.systemPackages = with pkgs; [
    cosmic-ext-applet-caffeine
    cosmic-ext-applet-external-monitor-brightness
    cosmic-ext-applet-minimon
    cosmic-ext-applet-privacy-indicator
    cosmic-ext-applet-weather
    cosmic-ext-applet-workspace-icons
  ];
}
