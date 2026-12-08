{ ... }:
{
    programs.git = {
        enable = true;
        
        settings = {
            
            user = {
                name = "Dante Suarez";
                email = "dante.suarezferrin1@gmail.com";
            };

            init.defaultBranch = "main";
            pull.rebase = true;
            push.autoSetupRemote = true;
        };

        extraConfig = {
            credential.helper = "store";
        };
    };
}
