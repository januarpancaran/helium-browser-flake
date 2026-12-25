{
  description = "Helium browser, packaged from the official Linux releases";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems =
        f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        helium = pkgs.callPackage ./package.nix { };
        default = helium;
      });

      overlays.default = final: _prev: {
        helium = final.callPackage ./package.nix { };
      };
    };
}
