# gbOS

![gbOS logo](assets/gbos-logo.svg)

**Made by Mankirat030**

gbOS is a small Linux distribution starter for old laptops, netbooks, thin clients, and low-power x86 devices.

## Build

Build on Linux, WSL2, or Docker.

```sh
./build.sh
```

The resulting image is written to `work/buildroot/output/images/gbos-x86_64.iso`.

Default development login is `gbos` with no password. Change this before distributing an image.

The default profile is intended for machines with at least 512 MB RAM and a 1 GHz+ x86 CPU. Hardware testing, signed updates, installer work, and a security review are still needed before production use.

## Guides

- [Installation guide](docs/INSTALL.md)
- [Features and user guide](docs/FEATURES.md)
