{ config, pkgs, secrets, ... }:

{
  services.calibre-web = {
    enable = true;

    listen = {
      ip = "0.0.0.0";
      port = 8091;
    };

    dataDir = "/var/lib/calibre-web";

    options = {
      calibreLibrary = "/data/calibre";

      enableBookUploading = true;
      enableBookConversion = true;
      enableKepubify = true;
    };
  };

  systemd.services.calibre-web = {
    wantedBy = [ "multi-user.target" ];
  };
}