{ config, pkgs, ... }:

{
 networking.firewall.allowedTCPPorts = [ 9988 ];
# UDP-hez:
# networking.firewall.allowedUDPPorts = [ 8080 ];
}