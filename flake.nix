{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    git-hooks.url = "github:fricklerhandwerk/git-hooks";
    git-hooks.flake = false;

    elm2nix.url = "github:dwayne/elm2nix";
    elm2nix.inputs.nixpkgs.follows = "nixpkgs";
    elm2nix.inputs.flake-utils.follows = "flake-utils";
  };

  # import flake attributes from ./flake/default.nix
  outputs =
    { self, ... }@inputs:
    let
      inherit (inputs.flake-utils.lib)
        eachDefaultSystem
        eachDefaultSystemPassThrough
        ;

      importFlake = arg: (system: (import ./. { inherit self inputs system; }).flake.${arg} or { });

      # independant of system (e.g. nixosModules)
      systemAgnosticFlake = eachDefaultSystemPassThrough (importFlake "systemAgnostic");

      # depends on system (e.g. packages.x86_64-linux)
      perSystemFlake = eachDefaultSystem (importFlake "perSystem");
    in
    systemAgnosticFlake // perSystemFlake;
}
