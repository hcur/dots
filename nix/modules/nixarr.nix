{ config, pkgs, secrets, ... }:

{
  nixarr = {
    enable = true;

    mediaDir = "/data/media";
    stateDir = "/data/media/.state/nixarr";

    readarr = {
        enable = true;
        port = 8092;
    };
  };
}
