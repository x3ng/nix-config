# nix-config

Personal NixOS and Home Manager configuration for the `ocean` host. NixOS
manages hardware, storage, services, and system integration; Home Manager
provides user software and its runtime environment. Some existing Home Manager
modules also contain historical application settings.

Repository ownership and instructions for agents are documented in
[AGENTS.md](AGENTS.md).

## Layout

| Path | Role |
| --- | --- |
| `flake.nix`, `flake.lock` | Outputs and pinned inputs |
| `hosts/` | Per-host composition and hardware overrides |
| `system/` | Base system settings |
| `hardware/` | Shared hardware modules |
| `software/` | Optional system software and services |
| `disko/` | Disk layouts and filesystems |
| `home/` | Home Manager packages and runtime modules |

The flake exposes `nixosConfigurations.ocean` and
`homeConfigurations."xen@ocean"`.

## Usage

From the repository root, build the desired generation before applying it:

```sh
nh os build path:.
nh home build path:.
```

Apply the NixOS or Home Manager generation as needed:

```sh
nh os switch path:.
nh home switch path:.
```

`path:.` includes local untracked files in the flake source. To update one input,
run `nix flake update <input>` and review `flake.lock` before building.

When the upstream binary cache is slow or unreachable, pass temporary mirror
substituters as extra Nix arguments. Mirrors may differ in availability and
speed depending on the package and network:

```sh
nh os switch path:. -- --option substituters "https://mirrors.ustc.edu.cn/nix-channels/store https://mirror.sjtu.edu.cn/nix-channels/store https://cache.nixos.org"
```

A normal NixOS switch does not partition or format disks. Disko provisioning
is a separate, explicit operation.
