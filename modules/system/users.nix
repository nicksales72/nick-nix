{ pkgs, ... }: {
  users.users.nick = {
    isNormalUser = true;
    shell = pkgs.nushell;
    extraGroups = [ "wheel" "networkmanager" "docker" "video" ];
    packages = with pkgs; [ tree feh wget zip unzip clang helix systemd firefox mpv git gcc gnumake cmake ghc jdk nodejs fastfetch ];
  };
}

