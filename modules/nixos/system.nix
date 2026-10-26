{ pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;

  # Upstream's Nix derivation references an undefined `version` variable and
  # passes a non-numeric version to CMake's project(VERSION ...), which breaks
  # the build. Patch the source until this is fixed upstream.
  astra-airlock-src = pkgs.applyPatches {
    name = "astra-airlock-src";
    src = inputs.astra-airlock.outPath;
    patches = [
      ./greeter/patches/astra-airlock-version.patch
      ./greeter/patches/astra-airlock-sessions.patch
    ];
  };

  # Airlock's shell imports QML modules (M3Shapes, Caelestia.*) that its
  # upstream derivation never adds to the QML import path, so quickshell
  # fails with "module ... is not installed" and greetd restart-loops.
  m3shapes = inputs.caelestia-shell.inputs.m3shapes.packages.${system}.default;
  caelestiaPlugin = inputs.caelestia-shell.packages.${system}.caelestia-shell.plugin;
  qtQmlPrefix = pkgs.qt6.qtbase.qtQmlPrefix;

  # `astra-airlock --sync` shells out to
  # `python3 -c "from caelestia.utils.scheme import get_scheme"`, so the
  # wrapped binary needs both the interpreter and Caelestia's site-packages.
  caelestiaPythonPath = pkgs.lib.concatStringsSep ":" (
    map (p: "${p}/${pkgs.python3.sitePackages}") [
      pkgs.caelestia-cli
      pkgs.python3Packages.materialyoucolor
      pkgs.python3Packages.pillow
    ]
  );

  astra-airlock = (pkgs.callPackage "${astra-airlock-src}/nix" {
    m3shapes = inputs.astra-airlock.inputs.m3shapes;
    quickshell = inputs.astra-airlock.inputs.quickshell.packages.${system}.default;
  }).overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      wrapProgram $out/bin/astra-airlock \
        --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.python3 ]} \
        --prefix PYTHONPATH : "${caelestiaPythonPath}" \
        --prefix QML2_IMPORT_PATH : "${m3shapes}/${qtQmlPrefix}" \
        --prefix QML2_IMPORT_PATH : "${caelestiaPlugin}/${qtQmlPrefix}"
    '';
  });
in
{
  boot.loader.systemd-boot.enable = false;
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    efiInstallAsRemovable = true;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_zen;

  services.displayManager.sddm.enable = false;

  services.greetd = {
    enable = true;
    astraAirlock = {
      enable = true;
      compositor = "cage";
      package = astra-airlock;
    };
  };

  # The upstream greetd module only uses the package for the greeter session;
  # it does not install it, so expose it for `astra-airlock --sync`.
  environment.systemPackages = [ astra-airlock ];

  security.sudo.extraRules = [
    {
      users = [ "rocco" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/astra-airlock -s";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/astra-airlock --sync";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  users.users.greeter.extraGroups = [ "video" "render" "input" ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    max-jobs = 2;
    cores = 2;
    auto-optimise-store = true;
    substituters = [
      "https://cache.nixos.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  systemd.services.NetworkManager-wait-online.enable = false;

  powerManagement.enable = true;
  services.fstrim.enable = true;
  services.upower.enable = true;
  services.gvfs.enable = true;
  services.power-profiles-daemon.enable = true;

  boot.kernel.sysctl = {
    "vm.max_map_count" = 1048576;
    "fs.inotify.max_user_watches" = 524288;
    "vm.swappiness" = 10;
    "fs.file-max" = 524288;
    "net.core.netdev_max_backlog" = 5000;
    "fs.inotify.max_user_instances" = 1024;
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
    "vm.dirty_background_ratio" = 5;
    "vm.dirty_ratio" = 10;
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MESSAGES = "en_US.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  security.pam.loginLimits = [
    { domain = "@audio"; item = "rtprio"; type = "-"; value = "95"; }
    { domain = "@audio"; item = "memlock"; type = "-"; value = "unlimited"; }
    { domain = "@audio"; item = "nice"; type = "-"; value = "-11"; }
  ];
}
