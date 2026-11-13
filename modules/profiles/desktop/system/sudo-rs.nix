{
    security.sudo.enable = false;
    security.sudo-rs = {
        enable = true;

        extraConfig = ''
            # Defaults passprompt="Password: "
            Defaults pwfeedback
        '';

        # extraRules = [
        #     {
        #         users = [ "rocco" ];
        #         commands = [
        #             {
        #                 command = "/run/current-system/sw/bin/astra-airlock -s";
        #                 options = [ "NOPASSWD" ];
        #             }
        #             {
        #                 command = "/run/current-system/sw/bin/astra-airlock --sync";
        #                 options = [ "NOPASSWD" ];
        #             }
        #         ];
        #     }
        # ];
    };
}
