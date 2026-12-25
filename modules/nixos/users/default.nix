{ config, ... }: {

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."gokann" = {
    isNormalUser = true;
    description = "gokann";
    extraGroups = [ "networkmanager" "wheel" ];
    #packages = with pkgs; [
    #  thunderbird
    #];
  };

}