{
  imports = [ ./user-groups.nix ];
  local.userGroups = [ "docker" ];

  virtualisation.docker.enable = true;
}
