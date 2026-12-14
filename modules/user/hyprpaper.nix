{ config, ... }: {
  services.hyprpaper = {
    enable = true;
    settings.wallpaper = {
      monitor = "";
      path = "${config.home.homeDirectory}/Pictures/PIA21972.png";
      fit_mode = "cover";
    };
  };
}
