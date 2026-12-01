{
    programs.git = {
        enable = true;

        settings = {
            user = {
                name = "Rocco";
                email = "roccomp4@protonmail.com";
            };

            credential.helper = "store";

            init = {
                defaultBranch = "main";
            };
        };
    };
}
