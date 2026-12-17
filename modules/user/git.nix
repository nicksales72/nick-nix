{ ... }: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "nicksales72";
        email = "nicksales72@gmail.com";
      };
      init.defaultBranch = "main";
      pull.rebase = false;
      push.autoSetupRemote = true;
    };
  };
}
