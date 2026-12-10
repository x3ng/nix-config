{ nixos-hardware, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix

    nixos-hardware.nixosModules.lenovo-thinkpad-t480
    ../../disko/single-disk-ext4.nix

    ../../modules/appimage.nix
    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/clash-verge.nix
    ../../modules/cosmic.nix
    ../../modules/firmware.nix
    ../../modules/flatpak.nix
    ../../modules/fonts.nix
    ../../modules/keyd.nix
    ../../modules/kmscon.nix
    ../../modules/libvirt.nix
    ../../modules/localsend.nix
    ../../modules/mihomo.nix
    ../../modules/networkmanager.nix
    ../../modules/nix.nix
    ../../modules/podman.nix
    ../../modules/power-profiles-daemon.nix
    ../../modules/printing.nix
    ../../modules/steam.nix
    ../../modules/tailscale.nix
    ../../modules/user-groups.nix
    ../../modules/waydroid.nix
  ];
}
