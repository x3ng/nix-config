{ ... }:

{
  nixpkgs.config.allowUnfree = true;

  home = {
    username = "xen";
    homeDirectory = "/home/xen";
    stateVersion = "26.11";

    sessionPath = [
      "$HOME/.local/bin"
    ];

    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };

  imports = [
    ./packages.nix
    ./modules/bash.nix
    ./modules/starship.nix
    ./modules/fzf.nix
    ./modules/yazi.nix
    ./modules/zoxide.nix
    ./modules/direnv.nix
    ./modules/firefox.nix
    ./modules/mpv.nix
    ./modules/trash.nix
    ./modules/fcitx5.nix
    ./modules/hyprland-plugins.nix
  ];
}
