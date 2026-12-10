{
  imports = [ ./user-groups.nix ];
  local.userGroups = [ "networkmanager" ];

  networking.networkmanager = {
    enable = true;
  };
}
