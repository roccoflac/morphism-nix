# { pkgs, ... }:
{
    programs.ssh = {
        enable = true;

        matchBlocks.homeserver = {
            hostname = "192.168.1.117";
            user = "server";
            identityFile = "~/.ssh/id_ed25519";
            identitiesOnly = true;
        };
    };
}
