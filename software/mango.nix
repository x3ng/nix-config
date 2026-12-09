{ config, pkgs, ... }:

{
  programs.mango.enable = true;
  services.displayManager.noctalia-greeter.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
    systemd = {
      enable = true;
      target = "mango-session.target";
    };
  };

  # Mango starts this upstream session target for graphical user services.
  systemd.packages = [ config.programs.mango.package ];

  # nixpkgs 的 mango 模块把接口名写成了 ScreenShot（大写 S），
  # 而 xdg-desktop-portal 查找的是 Screenshot。补上正确键，
  # 让截图 portal 使用 wlr 后端，而不是回落到 gtk。
  xdg.portal.config.mango."org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];

  environment.systemPackages = with pkgs; [
    kitty
    foot
    rofi
    kdePackages.breeze
    # Clipboard: wl-clipboard for wl-copy/wl-paste, clipse for history.
    wl-clipboard
    clipse
    # Used by keymode-hint.sh to parse `mmsg watch keymode`.
    jq
  ];
}
