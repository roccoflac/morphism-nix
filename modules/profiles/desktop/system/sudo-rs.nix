{
    security.sudo.enable = false;
    security.sudo-rs = {
        enable = true;

        extraConfig = ''
            # Defaults passprompt="Password: "
            Defaults pwfeedback
        '';
    };
}
