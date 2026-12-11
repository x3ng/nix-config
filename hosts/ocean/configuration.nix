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

  fonts.fontconfig.subpixel.rgba = "rgb";
  fonts.packages = with pkgs; [
    inter
    nerd-fonts.iosevka-term
    jetbrains-mono
    source-code-pro
    monaspace
    maple-mono.variable
    sarasa-gothic
    unifont
    lxgw-wenkai
    font-awesome
    material-design-icons
  ];

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
  environment.systemPackages = [ pkgs.libva-utils ];

  # Preserve the existing SSD stability workaround: 0 disables NVMe APST.
  # Revisit separately after checking this drive's suspend/resume reliability.
  boot.kernelParams = [ "nvme_core.default_ps_max_latency_us=0" ];

  local.storage.disks = [ "/dev/nvme0n1" ];

  # Compressed in-RAM swap; keeps memory headroom without disk wear.
  zramSwap.enable = true;

  services.printing.enable = true;

  # UDisks provides device discovery and authorised mounting for desktop clients.
  services.udisks2.enable = true;
  # USB device permissions for MTP clients (for example, Android file transfer).
  services.udev.packages = [ pkgs.libmtp.out ];
  # User-space mounts, including AppImage, portals, GVfs and tools such as sshfs.
  programs.fuse.enable = true;

  # Mihomo's native TUN integration registers temporary link DNS with resolved.
  # DHCP DNS remains configured and resumes when the TUN link is removed.
  networking.networkmanager.dns = "systemd-resolved";
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "no";
      DNSOverTLS = "no";
    };
  };

  networking.firewall.enable = true;
  # DNS and DHCP for guests on libvirt's default NAT network.
  networking.firewall.interfaces.virbr0 = {
    allowedTCPPorts = [ 53 ];
    allowedUDPPorts = [
      53
      67
    ];
  };

  services.openssh = {
    enable = true;
    # Expose SSH through explicit interface rules such as tailscale0, not LAN/WAN.
    openFirewall = false;
  };

  networking.firewall.interfaces.${config.services.tailscale.interfaceName}.allowedTCPPorts = [
    22
  ];
}
