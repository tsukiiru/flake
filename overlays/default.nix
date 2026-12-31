{ ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      qt6Packages = prev.qt6Packages.overrideScope (
        qfinal: qprev: {
          fcitx5-with-addons = qprev.fcitx5-with-addons.override {
            withConfigtool = false;
          };
        }
      );
    }) # disables config-tool
  ];
}
