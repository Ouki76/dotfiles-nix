{
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    settings = {
      monitor = [
        "DP-1,1680x1050@60,0x0,1"
        "DP-3,1920x1080@165,1680x0,1"
      ];
      animations.enabled = false;
      general = {
        gaps_in = 5;
        gaps_out = 5;

        border_size = 2;     

        layout = "dwindle";
      };
      decoration = {
        rounding = 0;
        rounding_power = 0;

        shadow.enabled = false;
        blur.enabled = false;
      };
      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };
      misc = {
        force_default_wallpaper = 1;
        disable_hyprland_logo = false;
      };
      input = {
        kb_layout = "us,ru";
        kb_options = "grp:alt_shift_toggle";
        accel_profile = "flat";
        force_no_accel = true;
      };
      # Binds
      "$mod" = "SUPER";
      bind = [
        # Applications
        "$mod SHIFT, RETURN, exec, alacritty"
        "$mod, RETURN, exec, rofi -show drun"
        # Compositor
        "$mod SHIFT, C, killactive,"
        "$mod SHIFT, E, exit,"
        "$mod, P, pseudo,"
        "$mod, J, togglesplit,"
        "$mod, V, togglefloating,"
        "$mod SHIFT, V, fullscreen,"
      ]
      # Workspaces
      ++ (
        builtins.concatLists (builtins.genList (i:
          let ws = i + 1;
          in [
            "$mod, code:1${toString i}, workspace, ${toString ws}"
            "$mod SHIFT, code:1${toString i}, movetoworkspace, ${toString ws}"
          ]
        ) 9)
      );
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
    };
  };
}
