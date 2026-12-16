# modules to use at work

{
  pkgs,
  lib,
  config,
  ...
}:

let
  cfg = config.sfw;
in

with lib;
{
  options.sfw.enable = mkEnableOption "steam";

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      disko
      fractal
      zed-editor
    ];

    security.polkit.extraConfig = ''
      polkit.addRule(function(action, subject) {
        if (subject.isInGroup("wheel"))
          return polkit.Result.YES;
      });
    '';
  };
}
