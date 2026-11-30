{ ... }:
{
  imports = [
    ../../disko/single-disk-ext4.nix
    ./hardware.nix

    # system — OS platform layer (required on every host)
    ../../system/boot.nix
    ../../system/locale.nix
    ../../system/nix.nix
    ../../system/storage.nix
    ../../system/fonts.nix
    ../../system/users
    ../../system/users/xen.nix

    # software — optional modules, pick per host
    ../../software/networkmanager.nix
    ../../software/firewall.nix
    ../../software/localsend.nix
    ../../software/openssh.nix
    ../../software/tailscale.nix
    ../../software/mihomo.nix
    ../../software/clash-verge.nix
    ../../software/keyd.nix
    ../../software/kmscon.nix
    ../../software/cups.nix
    ../../software/podman.nix
    ../../software/libvirt.nix
    ../../software/waydroid.nix
    ../../software/flatpak.nix
    ../../software/appimage.nix
    ../../software/steam.nix
    ../../software/hyprland.nix

    # hardware — physical devices
    ../../hardware/firmware.nix
    ../../hardware/audio.nix
    ../../hardware/bluetooth.nix
    ../../hardware/power/ppd.nix
  ];

  local.storage.disks = [
    "/dev/nvme0n1"
  ];

  networking.hostName = "ocean";
  system.stateVersion = "26.05";
}
