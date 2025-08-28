# Shell Configuration
{ config, pkgs, lib, ... }:

{
  programs.zsh = {
    enable = true;
    
    shellAliases = {
      ".." = "cd ..";
      "..." = "cd ../..";
      "ll" = "eza -la";
      "l" = "eza -l";
      "ls" = "eza";
      "tree" = "eza --tree";
      
      "g" = "git";
      "gs" = "git status";
      "ga" = "git add";
      "gc" = "git commit";
      "gp" = "git push";
      "gl" = "git pull";
      "gd" = "git diff";
      "gco" = "git checkout";
      "gb" = "git branch";
      
      "d" = "docker";
      "dc" = "docker-compose";
      "dps" = "docker ps";
      
      "rebuild" = "sudo nixos-rebuild switch --flake /etc/nixos#t480";
      "update" = "nix flake update /etc/nixos";
      "clean" = "sudo nix-collect-garbage -d";
      "search" = "nix search nixpkgs";
      
      "rm" = "rm -i";
      "cp" = "cp -i";
      "mv" = "mv -i";
    };
    
    initExtra = ''
      HISTSIZE=10000
      SAVEHIST=10000
      setopt SHARE_HISTORY
      setopt HIST_IGNORE_ALL_DUPS
      
      eval "$(zoxide init zsh)"
      eval "$(starship init zsh)"
    '';
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      command_timeout = 500;
      
      format = lib.concatStrings [
        "$directory"
        "$git_branch"
        "$git_status"
        "$cmd_duration"
        "$line_break"
        "$character"
      ];
      
      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
      
      directory = {
        truncation_length = 3;
        style = "bold cyan";
      };
      
      git_branch = {
        symbol = " ";
        style = "bold purple";
      };
    };
  };

  programs.zoxide.enable = true;
  programs.fzf.enable = true;
  programs.direnv.enable = true;
}