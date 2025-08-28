# Desktop Configuration
{ config, pkgs, lib, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    
    settings = {
      monitor = ", preferred, auto, 1";
      
      input = {
        kb_layout = "us,ru";
        kb_options = "grp:alt_shift_toggle,caps:escape";
        
        touchpad = {
          natural_scroll = true;
          tap-to-click = true;
        };
      };
      
      general = {
        gaps_in = 4;
        gaps_out = 8;
        border_size = 2;
        "col.active_border" = "rgb(7aa2f7)";
        "col.inactive_border" = "rgb(565f89)";
        layout = "dwindle";
      };
      
      decoration = {
        rounding = 8;
        blur = {
          enabled = true;
          size = 6;
          passes = 2;
        };
        drop_shadow = true;
      };
      
      animations = {
        enabled = true;
        bezier = "overshot, 0.05, 0.9, 0.1, 1.05";
        animation = [
          "windows, 1, 3, overshot"
          "border, 1, 5, default"
          "fade, 1, 3, default"
          "workspaces, 1, 3, default"
        ];
      };
      
      misc = {
        disable_hyprland_logo = true;
      };
      
      "$mod" = "SUPER";
      
      bind = [
        "$mod, Return, exec, kitty"
        "$mod, D, exec, wofi --show drun"
        "$mod, Q, killactive"
        "$mod, F, fullscreen"
        "$mod, V, togglefloating"
        ", Print, exec, grim -g \"$(slurp)\" - | wl-copy"
        "$mod, h, movefocus, l"
        "$mod, l, movefocus, r"
        "$mod, k, movefocus, u"
        "$mod, j, movefocus, d"
        "$mod SHIFT, h, movewindow, l"
        "$mod SHIFT, l, movewindow, r"
        "$mod SHIFT, k, movewindow, u"
        "$mod SHIFT, j, movewindow, d"
      ] ++ (builtins.concatLists (builtins.genList (
        x: let ws = builtins.toString (x + 1); in [
          "$mod, ${ws}, workspace, ${ws}"
          "$mod SHIFT, ${ws}, movetoworkspace, ${ws}"
        ]
      ) 9));
      
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
      
      exec-once = [ "waybar" "mako" ];
    };
  };

  programs.kitty = {
    enable = true;
    theme = "Tokyo Night";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    settings = {
      background_opacity = "0.95";
      window_padding_width = 10;
      scrollback_lines = 10000;
      enable_audio_bell = false;
    };
  };

  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        
        modules-left = [ "hyprland/workspaces" ];
        modules-center = [ "clock" ];
        modules-right = [ "cpu" "memory" "battery" "network" "pulseaudio" ];
        
        clock.format = "{:%H:%M}";
        cpu.format = "CPU {usage}%";
        memory.format = "RAM {percentage}%";
        battery.format = "BAT {capacity}%";
        network.format-wifi = "WiFi";
        pulseaudio.format = "VOL {volume}%";
      };
    };
    
    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 12px;
      }
      
      window#waybar {
        background: rgba(26, 27, 38, 0.95);
        color: #a9b1d6;
      }
      
      #workspaces button {
        padding: 0 8px;
        color: #565f89;
      }
      
      #workspaces button.active {
        color: #7aa2f7;
      }
      
      #clock {
        color: #c0caf5;
        font-weight: bold;
      }
      
      #cpu, #memory {
        color: #9ece6a;
        padding: 0 10px;
      }
      
      #battery {
        color: #7aa2f7;
        padding: 0 10px;
      }
      
      #network {
        color: #bb9af7;
        padding: 0 10px;
      }
      
      #pulseaudio {
        color: #7dcfff;
        padding: 0 10px;
      }
    '';
  };

  services.mako = {
    enable = true;
    backgroundColor = "#1a1b26";
    textColor = "#c0caf5";
    borderColor = "#7aa2f7";
  };
}