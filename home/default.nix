# Home Manager Configuration
{ config, pkgs, lib, ... }:

{
  imports = [
    ./shell
    ./programs
    ./desktop
  ];

  home = {
    username = "cizen";
    homeDirectory = "/home/cizen";
    stateVersion = "24.05";
    
    sessionVariables = {
      EDITOR = "nvim";
      BROWSER = "firefox";
      TERMINAL = "kitty";
    };
    
    packages = with pkgs; [
      obsidian
      vscode
      telegram-desktop
      mpv
      imv
      unzip
      p7zip
    ];
  };

  programs.home-manager.enable = true;
}