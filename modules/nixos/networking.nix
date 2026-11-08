{
    networking = {
        hostName = "nixos";
        networkmanager.enable = true;

        extraHosts = ''
            0.0.0.1 support.cradle.app
            0.0.0.1 api.staging.cradle.app
            0.0.0.1 accounts.cradle.app
            0.0.0.1 api.cradle.app
            0.0.0.1 cradle.app
        '';
    };
    # networking.hostName = "nixos";
    # networking.networkmanager.enable = true;

    # networking.extraHosts = ''
    #     0.0.0.1 support.cradle.app
    #     0.0.0.1 api.staging.cradle.app
    #     0.0.0.1 accounts.cradle.app
    #     0.0.0.1 api.cradle.app
    #     0.0.0.1 cradle.app
    # '';

    systemd.services.NetworkManager-wait-online.enable = false;
}
