{ nixos-hardware, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix

    ../../modules/nix.nix
    ../../modules/keyd.nix
    ../../modules/fonts.nix
    ../../modules/audio.nix
    ../../modules/steam.nix
    ../../modules/mihomo.nix
    ../../modules/cosmic.nix
    ../../modules/podman.nix
    ../../modules/kmscon.nix
    ../../modules/flatpak.nix
    ../../modules/libvirt.nix
    ../../modules/waydroid.nix
    ../../modules/appimage.nix
    ../../modules/firmware.nix
    ../../modules/tailscale.nix
    ../../modules/bluetooth.nix
    ../../modules/localsend.nix
    ../../modules/clash-verge.nix
    ../../modules/user-groups.nix
    ../../modules/networkmanager.nix

    ../../disko/single-disk-ext4.nix
    nixos-hardware.nixosModules.lenovo-thinkpad-t480
  ];
}
