{ lib, ... }:

{
  options.local.userGroups = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "Supplementary groups requested by the selected system modules.";
  };
}
