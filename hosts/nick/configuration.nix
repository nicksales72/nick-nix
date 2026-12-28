{ pkgs, gitcm, npdf, ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../imports/system-modules.nix
  ];

  programs.hyprland.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = [
    gitcm.packages.${pkgs.stdenv.hostPlatform.system}.default
    (pkgs.callPackage "${npdf}/package.nix" {})
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;  

  time.timeZone = "Canada/Eastern";
  i18n.defaultLocale = "en_US.UTF-8";

  services.logind.settings.Login = {
    HandlePowerKey = "suspend";
    HandlePowerKeyLongPress = "poweroff";
  };

  hardware.rtl-sdr.enable = true;
  services.udev.packages = with pkgs; [ vial ];

  services.power-profiles-daemon.enable = false;

  services.printing.enable = true;

  services.openssh.enable = true;

  security.polkit.enable = true;
  security.pam.services.hyprlock = {};

  system.stateVersion = "26.11";

  boot.initrd.luks.devices."luks-266645e0-6b50-4217-a322-5e4d1f051034".device = "/dev/disk/by-uuid/266645e0-6b50-4217-a322-5e4d1f051034";
}
