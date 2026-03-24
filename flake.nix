{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs { inherit system; };
      server_ip = "46.225.136.43";
    in {
      apps.default = {
        type = "app";
        program = toString (pkgs.writers.writeBash "ftl_website_deploy" ''
          rsync -av www/ root@${server_ip}:/srv/www/fixthislater.com
        '');
      };
    }
    );
}
