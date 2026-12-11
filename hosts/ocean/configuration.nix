{ config, pkgs, ... }:

let
  userName = "xen";
in
{
  networking.hostName = "ocean";
  system.stateVersion = "26.11";
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.${userName} = {
    isNormalUser = true;
    description = userName;
    shell = pkgs.bashInteractive;
    extraGroups = [ "wheel" ] ++ config.local.userGroups;
  };

  nix.settings.trusted-users = [ userName ];

  # Boot and hardware
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        configurationLimit = 20;

        # Keep boot entries under NixOS control; custom.cfg is optional.
        theme = null;
        splashImage = null;
        extraConfig = ''
          if [ -f "$prefix/custom.cfg" ]; then
            source "$prefix/custom.cfg"
          fi
        '';
      };
    };

    kernelPackages = pkgs.linuxPackages_latest;
  };

  # The T480 throttled service subscribes to power-source changes via UPower.
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Local thermal policy in addition to the upstream T480 throttling workaround.
  services.thermald.enable = true;

  hardware.graphics.enable = true;

  local.storage.disks = [ "/dev/nvme0n1" ];

  # Compressed in-RAM swap; keeps memory headroom without disk wear.
  zramSwap.enable = true;

  services.printing.enable = true;

  networking.firewall.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = false;
  };
}
