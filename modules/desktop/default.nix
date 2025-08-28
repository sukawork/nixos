# Desktop Environment - Hyprland
{ config, pkgs, lib, ... }:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.xserver = {
    enable = true;
    
    displayManager.gdm = {
      enable = true;
      wayland = true;
    };
    
    xkb = {
      layout = "us,ru";
      options = "grp:alt_shift_toggle,caps:escape";
    };
    
    libinput = {
      enable = true;
      touchpad = {
        naturalScrolling = true;
        tapping = true;
        disableWhileTyping = true;
      };
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
  };

  fonts = {
    packages = with pkgs; [
      (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
      inter
      noto-fonts
      noto-fonts-emoji
    ];
    
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "JetBrainsMono Nerd Font" ];
        sansSerif = [ "Inter" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  environment.systemPackages = with pkgs; [
    waybar
    wofi
    mako
    swaylock
    swayidle
    
    wl-clipboard
    grim
    slurp
    wf-recorder
    
    brightnessctl
    pamixer
    
    kitty
    firefox
    xfce.thunar
  ];

  services = {
    gvfs.enable = true;
    tumbler.enable = true;
    udisks2.enable = true;
  };
}