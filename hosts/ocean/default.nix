{ nixos-hardware, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix

    ../../modules/nix.nix
    ../../modules/keyd.nix
    ../../modules/audio.nix
    ../../modules/fonts.nix
    ../../modules/steam.nix
    ../../modules/hyprland.nix
    ../../modules/kmscon.nix
    ../../modules/podman.nix
    ../../modules/flatpak.nix
    ../../modules/libvirt.nix
    ../../modules/appimage.nix
    ../../modules/firmware.nix
    ../../modules/smartdns.nix
    ../../modules/waydroid.nix
    ../../modules/bluetooth.nix
    ../../modules/localsend.nix
    ../../modules/tailscale.nix
    ../../modules/clash-verge.nix
    ../../modules/user-groups.nix
    ../../modules/office-fonts.nix
    ../../modules/networkmanager.nix

    ../../disko/single-disk-ext4.nix
    nixos-hardware.nixosModules.lenovo-thinkpad-t480
  ];
}
