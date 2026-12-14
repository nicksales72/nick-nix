{ ... }: {
  programs = {
    nushell = {
      enable = true;
      shellAliases.cat = "bat";
    };
  };
}
