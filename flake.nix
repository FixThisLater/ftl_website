{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    let
      domain = "fixthislater.com";
    in
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs { inherit system; };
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
