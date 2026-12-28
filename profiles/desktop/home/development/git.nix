{
    programs.git = {
        enable = true;

        settings = {
            user = {
                name = "rocco";
                email = "rocco.secondary@proton.me";
            };

            credential.helper = "store";

            init = {
                defaultBranch = "main";
            };
        };
    };

    programs.gh = {
        enable = true;
        settings = {
            git_protocol = "ssh";
        };
    };
}
