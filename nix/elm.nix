{
  lib,
  pkgs,

  inputs,
  system,
  ...
}:
{
  shells.default = pkgs.mkShellNoCC {
    packages = [
      inputs.elm2nix.packages.${system}.default
    ]
    ++ (with pkgs; [
      elmPackages.elm
      elmPackages.elm-format
      elmPackages.elm-language-server
    ]);
  };
}
