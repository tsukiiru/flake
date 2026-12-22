{ ... }: {
  i18n.inputMethod.fcitx5 = {
    waylandFrontend = true;

    settings = {
      inputMethod = {
        GroupOrder."0" = "Default";
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "keyboard-us";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "mozc";
        "Groups/0/Items/2".Name = "bamboo";
      };
      globalOptions = {
        "Hotkey/TriggerKeys"."0" = "Control+Shift+Shift_L";
        Behavior.ActiveByDefault = true;
      };
    };
  };
}
