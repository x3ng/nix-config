{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    corefonts
    vista-fonts
    (callPackage ../packages/office-compat-fonts.nix { })
  ];
}
