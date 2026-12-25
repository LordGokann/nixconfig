{ ... }: {

  imports = [
    ./audio
    ./boot
    ./desktop/hyprland.nix
    ./desktop/mesa.nix
    ./desktop/quickshell.nix
    ./desktop/sddm.nix
    ./networking
    ./security
    ./services
    ./users
  ];

}