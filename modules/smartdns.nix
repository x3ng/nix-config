{ config, lib, ... }:

let
  listeners = [ "127.0.0.1:53" ] ++ lib.optional config.networking.enableIPv6 "[::1]:53";
in
{
  networking.resolvconf.useLocalResolver = true;

  services.smartdns = {
    enable = true;
    settings = {
      bind = listeners;
      bind-tcp = listeners;
      server-tls = [
        "223.5.5.5 -host-name dns.alidns.com -tls-host-verify dns.alidns.com"
        "120.53.53.53 -host-name dot.pub -tls-host-verify dot.pub"
      ];
    };
  };
}
