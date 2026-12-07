{ config, pkgs, ... }:
{
  boot.extraModulePackages = with config.boot.kernelPackages; [ 
    xpadneo 
    #xone
  ];

  # Use steam-hardware module for KK3 nintendo switch mode
  hardware.steam-hardware.enable = true;
  hardware.graphics.enable = true;

  # Bluetooth xbox gamepads
  hardware.xpadneo.enable = true;
  boot.extraModprobeConfig = '' options bluetooth disable_ertm=1 '';

  # Xbox wireless adapter
  #hardware.xone.enable = true;

  # Fixes Finals crashing on startup
  #boot.kernelParams = [ "clearcpuid=304" ];

  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "steamcontroller-udev-rules";
      text = builtins.readFile ./steamcontroller.rules;
      destination = "/etc/udev/rules.d/70-steamcontroller.rules";
    })
  ];

  environment.systemPackages = with pkgs; [
      steam
      steamcmd
      steam-tui
      steam-run
      heroic
      gamescope
      protonplus
      xemu
      r2modman
      gamemode
      clonehero
      sameboy
      moonlight
      sunshine
      mesa
      libva
      pince
      sidequest
      itch
  ];

  security.wrappers.sunshine = {
      owner = "root";
      group = "root";
      capabilities = "cap_sys_admin+p";
      source = "${pkgs.sunshine}/bin/sunshine";
  };
}
