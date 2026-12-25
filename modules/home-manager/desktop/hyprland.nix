{ lib, ... }: {

  wayland.windowManager = {

    hyprland = {
      enable = true;
      package = null;
      portalPackage = null;
      systemd.variables = ["--all"];

settings = {
      mod._var = "SUPER";

      bind = [
        # Ghostty
        {
          _args = [
            (lib.generators.mkLuaInline "mod .. \" + RETURN\"")
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"ghostty\")")
          ];
        }

        # Rofi
        {
          _args = [
            (lib.generators.mkLuaInline "mod .. \" + R\"")
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"rofi -show drun\")")
          ];
        }

        # Brave
        {
          _args = [
            (lib.generators.mkLuaInline "mod .. \" + B\"")
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"brave\")")
          ];
        }

        # Brave Origin
        {
          _args = [
            (lib.generators.mkLuaInline "mod .. \" + SHIFT + B\"")
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"brave-origin\")")
          ];
        }

        # VS Code
        {
          _args = [
            (lib.generators.mkLuaInline "mod .. \" + C\"")
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"code\")")
          ];
        }
      ];

    };
    };

  };

}