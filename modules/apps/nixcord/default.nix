{
  programs.nixcord = {
    enable = true;
    user = "sulya";

    discord.electron = {
      enable = true;
      clientMod = "equicord";
    };

    config = {
      autoUpdate = true;
      autoUpdateNotification = false;
      notifyAboutUpdates = false;
    };
  };

  imports = [
    ./plugins
  ];
}

