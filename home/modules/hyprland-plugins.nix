{ lib, pkgs, ... }:

let
  manifest = {
    compositorBin = "${pkgs.hyprland}/bin/";
    plugins = with pkgs.hyprlandPlugins; [
      "${hyprspace}/lib/libhyprspace.so"
    ];
  };
in
{
  # Only runtime paths belong here. The compositor owns loading and key bindings.
  xdg.dataFile."hypr-plugins/plugins.lua".text = ''
    return ${lib.generators.toLua { } manifest}
  '';
}
