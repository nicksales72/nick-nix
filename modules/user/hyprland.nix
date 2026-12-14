{ pkgs, ... }: {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    settings = {
      config.input = {
        follow_mouse = 2;
        accel_profile = "flat";
        sensitivity = 0;
        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
          clickfinger_behavior = true;
          tap_button_map = "lrm";
          scroll_factor = 0.1;
        };
      };

      device = {
        name = "rapoo-rapoo-gaming-device";
        sensitivity = -0.5;
      };

      monitor = [
        { output = "HDMI-A-1"; mode = "2560x1440@144.00"; position = "1920x0"; scale = 1; }
        { output = "eDP-1"; mode = "preferred"; position = "0x0"; scale = 1; }
      ];

      # Numeric IDs start at 1, so use a named workspace for 0.
      workspace_rule = [
        { workspace = "name:0"; monitor = "eDP-1"; default = true; }
        { workspace = "1"; monitor = "HDMI-A-1"; default = true; }
      ];

      window_rule = {
        name = "scratchpad";
        match.workspace = "special:scratchpad";
        float = true;
        center = true;
        size = "monitor_w*0.5 monitor_h*0.5";
      };
    };

    extraConfig = ''
      hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
      hl.env("HYPRCURSOR_SIZE", "24")
      hl.env("XCURSOR_THEME", "rose-pine-hyprcursor")
      hl.env("XCURSOR_SIZE", "24")
      hl.env("NIXOS_OZONE_WL", "1")

      local bind = hl.bind
      local dsp = hl.dsp
      bind("SUPER + SHIFT + C", dsp.exec_cmd("hyprctl reload"))
      bind("SUPER + SHIFT + R", dsp.exec_cmd("hyprctl reload"))
      bind("SUPER + W", dsp.window.close())
      bind("SUPER + Q", dsp.window.close())
      bind("SUPER + F", dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))

      for key, direction in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
        bind("SUPER + " .. key, dsp.focus({ direction = direction }))
        bind("SUPER + SHIFT + " .. key, dsp.window.move({ direction = direction }))
      end

      for digit = 0, 9 do
        local key = tostring(digit)
        local workspace = digit == 0 and "name:0" or digit
        bind("SUPER + " .. key, dsp.focus({ workspace = workspace }))
        bind("SUPER + SHIFT + " .. key, dsp.window.move({ workspace = workspace, follow = false }))
      end

      bind("SUPER + mouse:272", dsp.window.drag(), { mouse = true })
      bind("SUPER + mouse:273", dsp.window.resize(), { mouse = true })
      bind("SUPER + B", dsp.exec_cmd("firefox"))
      bind("SUPER + T", dsp.exec_cmd("ghostty"))
      bind("SUPER + D", dsp.exec_cmd("rofi -show drun"))
      local scratchpad = "special:scratchpad"
      local last_stashed
      bind("SUPER + minus", function()
        local window = hl.get_active_window()
        if not window or not window.workspace or window.workspace.name == scratchpad then return end
        last_stashed = "address:" .. window.address
        hl.dispatch(dsp.window.move({ workspace = scratchpad, follow = false }))
      end)
      bind("SUPER + SHIFT + minus", dsp.workspace.toggle_special("scratchpad"))

      -- On this keyboard '+' is Shift+=. Restore to the regular workspace
      -- underneath the scratchpad, even if the scratchpad is currently hidden.
      bind("SUPER + SHIFT + equal", function()
        local scratch = hl.get_workspace(scratchpad)
        local monitor = hl.get_active_monitor()
        if not scratch or not monitor or not monitor.active_workspace then return end

        local window = hl.get_active_window()
        if not window or not window.workspace or window.workspace.name ~= scratchpad then
          window = last_stashed and hl.get_window(last_stashed)
          if not window or not window.workspace or window.workspace.name ~= scratchpad then
            window = scratch.last_window or scratch:get_windows()[1]
          end
        end
        if not window then return end

        local target = "address:" .. window.address
        hl.dispatch(dsp.window.move({ window = target, workspace = monitor.active_workspace.addressable_name, follow = true }))
        hl.dispatch(dsp.window.float({ window = target, action = "unset" }))
      end)
      bind("SUPER + SHIFT + S", dsp.exec_cmd([[bash -lc 'grim -g "$(slurp)" ~/Pictures/$(date +%Y-%m-%d_%H-%M-%S).png']]))
      bind("SUPER + SHIFT + T", dsp.exec_cmd([[bash -lc 'grim -o HDMI-A-1 ~/Pictures/$(date +%Y-%m-%d_%H-%M-%S).png']]))

      bind("XF86AudioLowerVolume", dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
      bind("XF86AudioRaiseVolume", dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
      bind("XF86AudioMicMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
      bind("XF86AudioMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
      bind("XF86MonBrightnessDown", dsp.exec_cmd("brightnessctl set 10%-"))
      bind("XF86MonBrightnessUp", dsp.exec_cmd("brightnessctl set +10%"))

      hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("hypridle")
        hl.exec_cmd("nm-applet --indicator")
        hl.exec_cmd("otd-daemon")
        hl.exec_cmd("dex --autostart --environment hyprland")
        hl.exec_cmd("hyprctl setcursor rose-pine-hyprcursor 24")
      end)
    '';
  };

  home.packages = with pkgs; [
    grim slurp brightnessctl wl-clipboard
    hyprcursor hypridle hyprpaper hyprlock
  ];
}
