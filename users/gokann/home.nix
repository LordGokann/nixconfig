{ ... }: {

  imports = [ ../../modules/home-manager ];

  home.username = "gokann";
  home.homeDirectory = "/home/gokann";
  home.stateVersion = "26.11";

  programs = {
    home-manager.enable = true;
  };

}