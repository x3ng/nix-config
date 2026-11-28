{ pkgs, ... }:

{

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

}
