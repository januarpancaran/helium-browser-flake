# helium-browser-flake

An unofficial Nix flake for [Helium](https://github.com/imputnet/helium), a
private, fast, and honest web browser.

Supports `x86_64-linux` and `aarch64-linux`.

## Usage

### Run directly

```bash
nix run github:januarpancaran/helium-browser-flake
```

### Install to profile

```bash
nix profile install github:januarpancaran/helium-browser-flake
```

### Add to NixOS configuration

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    helium = {
      url = "github:januarpancaran/helium-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, helium, ... }: {
    nixosConfigurations.yourhost = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          nixpkgs.overlays = [ helium.overlays.default ];
          environment.systemPackages = [ pkgs.helium ];
        })
        # your other modules
      ];
    };
  };
}
```

### Add to Home Manager

Add the same input, pass `inputs` to your modules, then:

```nix
{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.helium.overlays.default ];
  home.packages = [ pkgs.helium ];
}
```

If Home Manager runs as a NixOS module with `home-manager.useGlobalPkgs = true`,
add the overlay in your NixOS configuration instead.

The command to launch the browser is `helium`.

## Updating

A GitHub workflow checks for new Helium releases daily.

To update manually:

1. Update the package: `./update.sh`

2. Test the build: `nix build -L`

3. Commit and push:
   `git commit -am "chore(deps): update helium" && git push`

## License

The Nix files are [MIT](./LICENSE) licensed. The packaging is adapted from
[NixOS/nixpkgs#605069](https://github.com/NixOS/nixpkgs/pull/605069) by ippyaku.

Helium itself is licensed under GPL-3.0 and BSD-3-Clause.
