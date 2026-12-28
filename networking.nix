{ config, pkgs, ... }:

{
 networking.firewall.allowedTCPPorts = [ 9988,9989 ];
# UDP-hez:
# networking.firewall.allowedUDPPorts = [ 8080 ];
}