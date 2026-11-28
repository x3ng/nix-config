# nix-config

Personal NixOS and Home Manager configuration for software installation and its
runtime environment. NixOS also manages host hardware, storage, system services,
and system integration. This flake does not deploy or update personal application
configuration.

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
substituters as extra Nix arguments:

```sh
nh os switch path:. -- --option substituters "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store https://mirrors.ustc.edu.cn/nix-channels/store https://mirrors.bfsu.edu.cn/nix-channels/store https://mirror.sjtu.edu.cn/nix-channels/store https://cache.nixos.org"
```

A normal NixOS switch does not partition or format disks. Disko provisioning
is a separate, explicit operation.
