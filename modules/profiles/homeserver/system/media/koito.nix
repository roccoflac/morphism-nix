# Koito music scrobbler.
#
# ListenBrainz-compatible scrobbler for the home LAN. nixpkgs supplies the
# hardened systemd unit; a static user keeps the SQLite database and import
# folder ownership stable for admin operations.
#
# The first-run credentials are Koito's defaults (`admin` / `changeme`).
# Change the password in the Web UI immediately after the first login.

{ lib, ... }:

let
    port = 4110;
in
{
    services.koito = {
        enable = true;

        environment = {
            KOITO_BIND_ADDR = "0.0.0.0";
            KOITO_LISTEN_PORT = port;
            KOITO_LOGIN_GATE = "true";
            KOITO_FORCE_TZ = "Europe/London";
        };
    };

    users.groups.koito = { };
    users.users.koito = {
        isSystemUser = true;
        group = "koito";
        home = "/var/lib/koito";
        description = "Koito scrobbler";
    };

    systemd.services.koito.serviceConfig = {
        DynamicUser = lib.mkForce false;
        User = "koito";
        Group = "koito";
        StateDirectoryMode = "0700";
    };

    # Expose the Web UI/API to the LAN only, matching the Seanime pattern.
    # The firewall is iptables, so this is inserted before the final reject
    # rule. The port stays closed to the wider internet at the router.
    networking.firewall.extraCommands = ''
        iptables -A nixos-fw -p tcp -s 192.168.1.0/24 --dport ${toString port} -j nixos-fw-accept
    '';
}
