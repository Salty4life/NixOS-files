{
  lib,
  pkgs,
  config,
  ...
}:
{
  options.alcaide.applications.proton.enable = lib.mkEnableOption "proton config";

  config = lib.mkIf config.alcaide.applications.proton.enable {

    home.packages = with pkgs; [
      protonmail-desktop
      proton-vpn
      proton-vpn-cli
      proton-pass
      proton-pass-cli
      proton-authenticator
    ];
  };
}
