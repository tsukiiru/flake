{ pkgs, ... }: {
  xdg.portal.config = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal-gnome
    ];
    config.common.default = [ "gtk" ];
    # niri."org.freedesktop.impl.portal.FileChooser" = "gtk";
  };
}
