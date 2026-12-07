# Roudix Browser

A single Nix flake for the Roudix browser packages: Brave channels (including Brave Origin) and rolling Helium builds.

The repository combines the supplied `brave-preview` and `helium-nix-rolling` projects while keeping their update processes and version data independent.

## Packages

### Brave (`x86_64-linux`)

- `brave-stable`
- `brave-beta`
- `brave-nightly`
- `brave-origin`
- `brave-origin-beta`
- `brave-origin-nightly`

### Helium (`x86_64-linux`, `aarch64-linux`)

- `helium` (default; same as the tarball build)
- `helium-tarball`
- `helium-appimage`

Brave packages are x86_64-only in this flake because the supplied Brave package definitions download AMD64 Debian packages. Helium retains the x86_64 and ARM64 support from the rolling source project.

## Use from another flake

Add one input for the whole repository:

```nix
{
  inputs.roudix-browser = {
    url = "github:RoudineBWT/roudix-browser";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}
```

Install packages in NixOS or Home Manager:

```nix
{ inputs, pkgs, ... }:
{
  environment.systemPackages = [
    inputs.roudix-browser.packages.${pkgs.system}.brave-nightly
    inputs.roudix-browser.packages.${pkgs.system}.helium
  ];
}
```

For Brave's NixOS `programs.brave-*` options and policy configuration, import the module:

```nix
{ inputs, ... }:
{
  imports = [ inputs.roudix-browser.nixosModules.default ];

  programs.brave-nightly.enable = true;
  # Other available options: brave-beta, brave-stable,
  # brave-origin, brave-origin-beta, brave-origin-nightly.
}
```

The Brave overlay is also exported as `inputs.roudix-browser.overlays.default`.

## Direct use

```bash
nix run github:RoudineBWT/roudix-browser#brave-nightly
nix run github:RoudineBWT/roudix-browser#helium
nix build github:RoudineBWT/roudix-browser#helium-appimage
```

## Automatic updates

`check-release.yml` looks for new Brave and Helium releases every hour and starts the matching updater (each also runs every six hours as a fallback). The updaters are independent so one browser's release cadence cannot affect the other:

- **Brave:** on each new release, updates the channels that moved, builds all six packages, then commits the updated Nix expressions.
- **Helium:** on each new release, recalculates hashes for both formats on both architectures, builds all four combinations, then commits `browsers/helium/versions.nix` only after successful builds.

- **flake.lock:** updated daily, committed only once every package still builds.

All of these workflows also support manual runs through the GitHub Actions tab. Repository Actions must have permission to write contents (`Settings → Actions → General → Workflow permissions → Read and write permissions`).

## Local maintenance

Requirements: Nix with flakes enabled, `curl`, `jq`, and (for Brave) `nix-prefetch-url`.

```bash
./scripts/update-brave.sh
./scripts/update-helium.sh
```

Then build the desired package, for example:

```bash
nix build .#brave-nightly
nix build .#helium
nix build .#helium-appimage
```

## Layout

```text
roudix-browser/
├── browsers/helium/versions.nix
├── modules/brave-browser.nix
├── pkgs/                  # Brave and Helium package expressions
├── scripts/               # Independent updater scripts
├── .github/workflows/     # Independent update and build workflows
├── flake.nix
└── flake.lock
```

## Upstream projects

- Brave Browser: https://github.com/brave/brave-browser
- Helium Linux releases: https://github.com/imputnet/helium-linux
- Helium browser: https://github.com/imputnet/helium
