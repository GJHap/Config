{ config, pkgs, ... }:
let
  configPath = import ../../configPath.nix { inherit pkgs; };
in
{
  home.packages = with pkgs; [
    (if stdenv.hostPlatform.isDarwin then ghostty-bin else ghostty)
  ];
  xdg.configFile.ghostty = {
    source = config.lib.file.mkOutOfStoreSymlink "${configPath}/ghostty";
  };
}
