{
    users.users.server = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];

        openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIItFJxQRmO++bfCtAnNz/ttaCUdZjbobXWue9UwfIisy rocco@nixos"
        ];
    };
}
