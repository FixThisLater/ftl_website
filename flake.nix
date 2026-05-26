{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs { inherit system; };
      domain = "fixthislater.com";
    in {
      apps.default = {
        type = "app";
        program = toString (pkgs.writers.writeBash "website_deploy" ''
          rsync -av www/ root@${domain}:/srv/www/${domain}
        '');
      };
    }
    );
}
