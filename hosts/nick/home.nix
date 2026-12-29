{ pkgs, ... }: {
  imports = [
    ../../imports/user-modules.nix
  ];

  programs.home-manager.enable = true;

  home.username = "nick";
  home.homeDirectory = "/home/nick";
  home.stateVersion = "26.11";

  home.file = { };

  home.pointerCursor = {
    enable = true;
    name = "rose-pine-cursor";
    package = pkgs.rose-pine-cursor;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    x11.defaultCursor = "rose-pine-cursor";
  };
  
  home.packages = with pkgs; [
    htop
    bat
    opencode
    anki
    beeper
    discord
    spotify
    sdrpp
    pandoc
    gimp
    freecad
    vial
    lean4
    go
    cargo
    rustc
    clang-tools
    cabal-install
    rose-pine-cursor
    rose-pine-hyprcursor
    texliveFull
  ];
}
