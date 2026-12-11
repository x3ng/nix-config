{ pkgs, ... }:

{

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  programs.nix-ld.enable = true;
  # Runtime libraries for non-Nix binaries (e.g. the npm-installed opencode
  # binary, which dlopens the native Wayland/X11 clipboard backends).
  programs.nix-ld.libraries = with pkgs; [
    wayland
    libxcb
    libX11
  ];

  programs.nh.enable = true;

  environment.systemPackages = with pkgs; [
    home-manager
  ];
}
