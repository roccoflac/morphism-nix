{
    config,
    lib,
    pkgs,
    ...
}:

{
    networking.networkmanager.enable = true;

    users.users.server = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];

        openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIItFJxQRmO++bfCtAnNz/ttaCUdZjbobXWue9UwfIisy rocco@nixos"
        ];
    };

    services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
    services.logind.settings.Login.HandleLidSwitch = "ignore";

    services.openssh = {
        enable = true;

        settings = {
            PasswordAuthentication = true;
            PermitRootLogin = "no";
        };
    };

    programs.git.enable = true;

    environment.systemPackages = with pkgs; [
        gh
    ];
}
