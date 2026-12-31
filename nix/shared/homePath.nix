{ pkgs }:
let
  username = import ./username.nix { };
in
if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${username}" else "/home/${username}"
