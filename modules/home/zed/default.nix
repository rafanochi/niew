{ lib, config, ... }:
let
  cfg = config.my-zed;
in
with lib;
{
  options.my-zed.enable = mkEnableOption "Zed Config";
  config = mkIf cfg.enable {
    programs.zed-editor = {
      enable = true;

      extensions = [
        "xcode-themes"
        "colored-zed-icons-theme"
        "toml"
        "nix"
        "just"
      ];
      
      userSettings = {
        disable_ai = true;
        vim_mode = true;
        ui_font_size = 18;
        buffer_font_size = 16;
        buffer_font_family = "SFMono Nerd Font";
        inlay_hints.enabled = true;

        features = {
          copilot = false;
        };
        telemetry = {
          metrics = false;
          diagnostics = false;
        };
        project_panel = {
          dock = "left";
        };
        theme = {
          dark = "Xcode Classic Darker";
          light = "Xcode Default Light";
        };
        rust-analyzer = {
          procMacro.enable = true;
          cargo = {
            targetDir = "target/zed";
          };
        };
      };
    };   
  };
}