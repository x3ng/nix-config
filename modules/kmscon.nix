{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;
  fonts.packages = [ pkgs.maple-mono.NF-CN ];

  services.kmscon = {
    enable = true;
    useXkbConfig = true;
    config = {
      font-name = "Maple Mono NF CN";
    };
  };
}
