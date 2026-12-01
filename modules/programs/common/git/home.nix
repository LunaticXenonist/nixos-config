{config, ...}: {
	programs = {
		diff-so-fancy.enable = true;
    git = {
  		enable = true;
	  	lfs.enable = true;
		  signing.format = "openpgp";
  		settings = {
  			user = {
  				name = "Cole Gibbs";
  				email = "colemgibbs@gmail.com";
  				signingkey = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
  				};
  			color.ui = true;
  			commit = {
  				gpgsign = true;
  				verbose = true;
  			};
  			gpg = {
  				format = "ssh";
  			};
  			init = {
  				defaultBranch = "main";
  			};
  			submodule = {
  				recurse = true;
  			};
  		};
      includes = [{
        condition = "gitdir:${config.home.homeDirectory}/Desktop/EDOPro/ProjectIgnis/";
        contents = {
          init.defaultBranch = "master";
        };
      }];
	  };
  };
}
