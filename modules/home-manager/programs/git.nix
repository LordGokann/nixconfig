{ pkgs, ... }: {

  programs.git = {
    enable = true;
    settings.user = {
      name = "LordGokann";
      email = "lordgokann@gmail.com";
    };

  };

}