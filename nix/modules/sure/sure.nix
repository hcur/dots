{ config, pkgs, ... }:

{
  sops.templates."sure.env" = {
    content = ''
      SECRET_KEY_BASE=${config.sops.placeholder.sure_secretkey}
      ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY=${config.sops.placeholder.sure_active-record-encryption-primary-key}
      ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY=${config.sops.placeholder.sure_active-record-encryption-deterministic-key}
      ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT=${config.sops.placeholder.sure_active-record-encryption-key-derivation-salt}
    '';

    mode = "0400";
  };

  imports = [ ./docker-compose.nix ];
}