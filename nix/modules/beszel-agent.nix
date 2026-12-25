{ config, pkgs, lib, ... }:

# Module to configure a beszel monitoring agent.
# Points to nest as the hub. Requires each machine to
#  have a token file at /var/lib/beszel-agent/token

{
  services.beszel.agent = {
    enable = true;
    openFirewall = true;

    environment = {
      # URL is localhost right now; will need to change this if/when
      # I ever get more machines in my homelab
      HUB_URL = "127.0.0.1:8090";

      TOKEN_FILE = "/var/lib/beszel-agent/token";
    };
  };

  sops.templates."beszel-agent.env".content = ''
    KEY=${config.sops.placeholder.beszel_hub-key}
  '';

  systemd.services.beszel-agent.serviceConfig.EnvironmentFile =
    lib.mkForce config.sops.templates."beszel-agent.env".path;
}