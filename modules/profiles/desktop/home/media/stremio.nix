# Stremio desktop shell.
#
# The streaming server runs on the homeserver inside the torrent VPN namespace
# (see "Stremio" in the README). This shell still starts its own local server on
# 127.0.0.1:11470 to serve the proxied web UI, so the startup URL tells the web
# app to use the homeserver's server for torrents and playback.

{
    pkgs,
    ...
}:

let
    # The outer query string is forwarded verbatim by /proxy.
    startupUrl = "http://127.0.0.1:11470/proxy/d=https%3A%2F%2Fweb.stremio.com%2F?streamingServerUrl=http%3A%2F%2Fhomeserver%3A11470";

    stremioRemote = pkgs.writeShellScriptBin "stremio-remote" ''
        exec ${pkgs.stremio-linux-shell}/bin/stremio --url '${startupUrl}' "$@"
    '';
in
{
    home.packages = [
        pkgs.stremio-linux-shell
        stremioRemote
    ];

    # Same filename as the package's entry, so this one wins in the launcher.
    # DBusActivatable must be off or the desktop would start the shell through
    # its D-Bus service, which ignores the URL above.
    xdg.desktopEntries."com.stremio.Stremio" = {
        name = "Stremio";
        genericName = "Media Center";
        comment = "Stream movies and series";
        exec = "${stremioRemote}/bin/stremio-remote %u";
        icon = "com.stremio.Stremio";
        terminal = false;
        type = "Application";
        categories = [
            "AudioVideo"
            "Video"
            "Player"
        ];
        mimeType = [ "x-scheme-handler/stremio" ];
        settings = {
            DBusActivatable = "false";
        };
    };
}
