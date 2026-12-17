{ lib, ... }:

with lib.gvariant;

{
  programs.dconf.profiles.user.databases = [
    {
      lockAll = true; # prevents overriding
      settings = {
        "org/gnome/Console" = {
          custom-font = "SFMono Nerd Font 12";
          font-scale = 1.0;
          use-system-font = false;
        };

        "org/gnome/desktop/interface" = {
          accent-color = "purple";
          color-scheme = "prefer-dark";
          cursor-blink = true;
          cursor-blink-time = mkInt32 1000;
          cursor-size = mkInt32 24;
          cursor-theme = "Adwaita";
          icon-theme = "Adwaita";
          document-font-name = "SF Pro 11 @opsz=17";
          font-name = "SF Pro weight=509 11 @opsz=17,wght=509";
          monospace-font-name = "SFMono Nerd Font 12";
          enable-animations = true;
        };

        "org/gnome/desktop/input-sources" = {
          xkb-options = [ "ctrl:nocaps" ];
        };

        "org/gnome/desktop/wm/keybindings" = {
          begin-resize = [ "<Super>r" ];
          move-to-workspace-left = [ "<Shift><Alt>h" ];
          move-to-workspace-right = [ "<Shift><Alt>l" ];
          show-desktop = [ "<Super>d" ];
          switch-to-workspace-left = [ "<Control><Alt>h" ];
          switch-to-workspace-right = [ "<Control><Alt>l" ];
        };

        "org/gnome/desktop/wm/preferences" = {
          button-layout = "icon:minimize,maximize,close";
          resize-with-right-button = true;
        };

        "org/gnome/shell" = {
          disabled-extensions = [ "just-perfection-desktop@just-perfection" ];
          enabled-extensions = [
            "blur-my-shell@aunetx"
            "dash-to-dock@micxgx.gmail.com"
            "space-bar@luchrioh"
          ];
          favorite-apps = [ "org.gnome.Nautilus.desktop" ];
          # last-selected-power-profile="performance";
          # welcome-dialog-last-shown-version="51.1";
        };

        "org/gnome/shell/extensions/blur-my-shell" = {
          settings-version = mkInt32 15;
        };

        "org/gnome/shell/extensions/blur-my-shell/appfolder" = {
          override-background = true;
          style-dialogs = mkInt32 0;
        };

        "org/gnome/shell/extensions/blur-my-shell/applications" = {
          blur = false;
          blur-on-overview = false;
          dynamic-opacity = true;
          opacity = mkInt32 131;
          pipeline = "pipeline_default";
          pipeline-auto-mode = true;
          pipeline-dark = "pipeline_default";
          pipeline-light = "pipeline_default_light";
          static-blur = true;
        };

        "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
          pipeline = "pipeline_dock";
          pipeline-dark = "pipeline_liquid_glass";
          pipeline-light = "pipeline_liquid_glass";
          static-blur = false;
          style-dash-to-dock = mkInt32 2;
        };

        "org/gnome/shell/extensions/blur-my-shell/dash-to-panel" = {
          blur-original-panel = true;
        };

        "org/gnome/shell/extensions/blur-my-shell/overview" = {
          override-overview-component-style = true;
          style-components = mkInt32 3;
        };

        "org/gnome/shell/extensions/blur-my-shell/panel" = {
          blur = true;
          contrast-panel = false;
          force-light-text = false;
          gradient-panel = false;
          match-theme-in-overview = false;
          no-corner-on-proximity = false;
          override-background = true;
          override-background-dynamically = false;
          override-background-dynamically-mode = mkInt32 0;
          pipeline = "pipeline_default";
          pipeline-dark = "pipeline_liquid_glass";
          pipeline-light = "pipeline_liquid_glass";
          static-blur = true;
          unblur-in-overview = true;
        };

        "org/gnome/shell/extensions/blur-my-shell/popup" = {
          blur-behind-dialogs = false;
          pipeline = "pipeline_vapor_glass";
          pipeline-auto-mode = false;
          pipeline-dark = "pipeline_liquid_glass";
          pipeline-dialog-backdrop = "pipeline_backdrop";
          pipeline-light = "pipeline_liquid_glass";
          static-blur = false;
          style-popup = mkInt32 2;
        };

        "org/gtk/gtk4/settings/file-chooser" = {
          show-hidden = true;
        };
      };
    }
  ];
}
