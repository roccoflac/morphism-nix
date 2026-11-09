# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
    config,
    lib,
    pkgs,
    ...
}:

{
    # Use the systemd-boot EFI boot loader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.timeout = 2; # Fast reboot times

    boot.kernelPackages = pkgs.linuxPackages;

    # Configure network connections interactively with nmcli or nmtui.
    networking.networkmanager.enable = true;

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Select internationalisation properties.
    # console = {
    #   font = "Lat2-Terminus16";
    #   keyMap = "us";
    #   useXkbConfig = true; # use xkb.options in tty.
    # };

    # Configure keymap in X11
    # services.xserver.xkb.layout = "us";
    # services.xserver.xkb.options = "eurosign:e,caps:escape";

    users.users.server = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];

        openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIItFJxQRmO++bfCtAnNz/ttaCUdZjbobXWue9UwfIisy rocco@nixos"
        ];
    };

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
    services.logind.settings.Login.HandleLidSwitch = "ignore";

    services.openssh = {
        enable = true;

        settings = {
            PasswordAuthentication = true;
            PermitRootLogin = "no";
        };
    };
    services.qbittorrent = {
        enable = true;
        webuiPort = 8080;
        torrentingPort = 51413;

        serverConfig = {
            LegalNotice.Accepted = true;

            Preferences = {
                WebUI = {
                    Username = "admin";
                };
            };

            BitTorrent.Session = {
                DefaultSavePath = "/srv/torrents/";
            };
        };
    };
    # Allow Web UI and torrent traffic
    networking.firewall.allowedTCPPorts = [
        8080
        51413
    ];
    networking.firewall.allowedUDPPorts = [ 51413 ];

    programs.git.enable = true;

    programs.gh = {
        enable = true;
        # settings = {
        #     git_protocol = "ssh";
        #     # You can also set custom aliases here
        #     aliases = {
        #         co = "pr checkout";
        #     };
        # };
    };
}
