{
  description = "Git Portal";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      luaunit = pkgs.lua52Packages.luaunit;
      lua = pkgs.lua52Packages.lua;
      luaunitPath = "${luaunit}/share/lua/5.2/?.lua";
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ lua luaunit ];
        shellHook = ''
          export LUA_PATH="$LUA_PATH;${luaunitPath}"
          export LUA_PATH="$LUA_PATH;./?/init.lua"
        '';
      };
    };
}
