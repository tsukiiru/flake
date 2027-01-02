{
  pkgs,
  lib,
  username,
  ...
}:
let
  # define some packages :3
  milk_grub = pkgs.fetchFromGitHub {
    owner = "tsukiiru";
    repo = "MilkGrub";
    rev = "28644023f74e4830d97ef3a551714fe6c984f02b";
    sha256 = "0a3ap455sl0npch5jh51gqc18fj7d97r5xqrqlj29v56sm4k8cvj";
  };
in
{
  imports = [
    /etc/nixos/hardware-configuration.nix
    ./packages.nix
  ];

  nixpkgs = {
    config = {
      allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "aseprite"
          "nvidia-x11"
          "nvidia-settings"
          "nvidia-kernel-modules"
          "davinci-resolve"
          "obsidian"
          "steam"
          "steam-unwrapped"
        ];
      nvidia.acceptLicense = true;
    };
  };

  boot = {
    kernelParams = [ "nvidia-drm.fbdev=1" ];
    loader = {
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        efiSupport = true;
        devices = [ "nodev" ];
        useOSProber = true;
        theme = milk_grub;
      };
    };
  };

  networking = {
    firewall.enable = true;
    hostName = username;
    nameservers = [
      "1.1.1.1"
      "9.9.9.9"
    ];
    networkmanager.enable = true;
  };

  time.timeZone = "Asia/Ho_Chi_Minh";

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  services = {
    gnome.gnome-keyring.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
    flatpak.enable = false;
    getty.autologinUser = username;
    xserver.videoDrivers = [ "nvidia" ];
    udev = {
      enable = true;
      packages = [
        (pkgs.writeTextFile {
          name = "stupidtablet_udev";
          text = ''
            ENV{ID_VENDOR_ID}=="08f2",ENV{ID_MODEL_ID}=="6811",ENV{LIBINPUT_CALIBRATION_MATRIX}="0 -1 1 1 0 0"
          ''; # calibrate the tablet to rotate 90 deg clockwise
          destination = "/etc/udev/rules.d/99-stupidtablet.rules";
        })
      ];
    };
  };

  environment = {
    variables = {
      FZF_DEFAULT_OPTS = "--color=bg+:#1D2428,bg:#1D2428,spinner:#AFDFE6,hl:#AFDFE6,fg:#F8F9E8,header:#AFDFE6,info:#96B4AA,pointer:#F7A182,marker:#F5D098,fg+:#F8F9E8,prompt:#F3C0E5,hl+:#AFDFE6,selected-bg:#3D494D,border:#2D393D,label:#F8F9E8"; # isn't this beautiful <3
      EDITOR = "nvim";
    };
    sessionVariables = rec {
      XDG_BIN_HOME = "$HOME/.local/bin";
      PATH = [ "${XDG_BIN_HOME}" ];
    };
  };

  programs = {
    nix-ld = {
      enable = true;
      libraries = with pkgs; [ curl ];
    };
    mango.enable = true;
    bash.interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
    fish.enable = true;
    steam = {
      enable = false;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-bamboo
        fcitx5-mozc
      ];
    };
  };

  xdg.portal.enable = true;

  users = {
    users.${username} = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "video"
        "render"
        "input"
      ];
    };
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      modesetting.enable = true;
      open = false;
      branch = "legacy_535"; # old branch since i'm BROKE
      powerManagement.enable = false;
      nvidiaSettings = false;
    };
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
