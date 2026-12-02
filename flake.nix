{
  description = "LunaticXenonist's Flake for NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

   nixos-hardware = {
	url = "github:NixOS/nixos-hardware";
   };

    home-manager = {
    	url = "github:nix-community/home-manager";
	inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
    	url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
	inputs.nixpkgs.follows = "nixpkgs";
    };


    frc-nix = {
      url = "github:frc4451/frc-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };	
  };

  outputs = {...}@inputs: let 
   		lib = inputs.nixpkgs.lib;
		user = "cole";
		systems = ["x86_64-linux"];
		eachSystem = lib.genAttrs systems;
		sysPkgs = eachSystem (system: 
			import inputs.nixpkgs {
			system = "x86_64-linux";
			config.allowUnfree = true;
      overlays = [inputs.frc-nix.overlays.default];
		});
  	in { 
		nixosConfigurations = import ./hosts/default.nix {
			inherit lib user inputs sysPkgs;
    		};
    formatter = eachSystem (system: inputs.nixpkgs.legacyPackages.${system}.alejandra);
  	};
}
