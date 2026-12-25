
{ config, pkgs, secrets, ... }:

# Module to host beszel's hub and receive all the updates
# from each beszel agent.

{
  services.beszel.hub = {
    enable = true;
    host = "0.0.0.0";
    port = 8090;
  };
}