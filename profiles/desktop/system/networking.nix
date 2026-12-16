{
    networking = {
        hostName = "desktop";
        networkmanager.enable = true;

        extraHosts = ''
            0.0.0.0 support.cradle.app
            0.0.0.0 api.staging.cradle.app
            0.0.0.0 accounts.cradle.app
            0.0.0.0 api.cradle.app
            0.0.0.0 cradle.app
            0.0.0.0 www.ikstore.com
            0.0.0.0 txc.ikmultimedia.com
        '';
    };

    systemd.services.NetworkManager-wait-online.enable = false;
}
