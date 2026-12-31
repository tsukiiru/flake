{ lib, username, ... }:
{
  imports =
    builtins.map (x: "/home/${username}/flake/home/" + x) (builtins.attrNames (builtins.readDir ./home))
    ++ [
      ./home/xdg.nix
    ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "discord"
      "discord-unwrapped"
      "spotify"
    ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.05";
  }
  // import ./config/sourcing.nix { };

  gtk = {
    colorScheme = "dark";
    cursorTheme = "BreezeX-RosePineDawn-Linux";
  };
}
