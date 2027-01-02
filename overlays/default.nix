{ inputs, ... }: {
  nixpkgs.overlays =
    with inputs;
    [
      goog.overlays.default
      mangowm.overlays.default
    ]
    ++ [
      (final: prev: {
        qt6Packages = prev.qt6Packages.overrideScope (
          qfinal: qprev: {
            fcitx5-with-addons = qprev.fcitx5-with-addons.override {
              withConfigtool = false;
            };
          }
        );
      }) # disables fcitx5-configtool (hopefully)
    ];
}
