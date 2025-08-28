# Core System Configuration
{ config, pkgs, lib, ... }:

{
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 2;
    };
    
    kernelPackages = pkgs.linuxPackages_latest;
    
    kernelParams = [
      "quiet"
      "loglevel=3"
      "systemd.show_status=false"
      "rd.udev.log_level=3"
    ];
    
    kernel.sysctl = {
      "vm.swappiness" = 10;
    };
    
    tmp.cleanOnBoot = true;
  };

  networking = {
    networkmanager.enable = true;
    firewall.enable = false;
    useDHCP = false;
  };

  hardware = {
    cpu.intel.updateMicrocode = true;
    
    opengl = {
      enable = true;
      driSupport = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vaapiIntel
      ];
    };
    
    bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services = {
    tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        START_CHARGE_THRESH_BAT0 = 75;
        STOP_CHARGE_THRESH_BAT0 = 85;
      };
    };
    
    thermald.enable = true;
    fstrim.enable = true;
  };

  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    curl
    htop
    tree
    
    # Modern CLI tools
    bat
    eza
    fd
    ripgrep
    sd
    bottom
    procs
    
    # System tools
    pciutils
    usbutils
    lshw
  ];

  security = {
    sudo = {
      wheelNeedsPassword = true;
      extraConfig = ''
        Defaults timestamp_timeout=30
      '';
    };
    polkit.enable = true;
  };

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };
}