# gbOS

gbOS is a small Linux distribution starter for old laptops, netbooks, thin clients, and low-power x86 devices.

Design goals:

- Boots on legacy BIOS and modern UEFI x86 systems
- Uses BusyBox, musl, and a small Linux kernel through Buildroot
- Keeps the default image small and memory-friendly
- Includes networking, SSH, a simple browser-ready X desktop, and a text recovery shell
- Runs comfortably from a USB stick or a small disk

## Build

Build on Linux, WSL2, or Docker. A native Windows PowerShell build is not supported because Buildroot needs standard Unix build tools.

```sh
./build.sh
```

The first build downloads Buildroot and its sources. The resulting image is written to `work/buildroot/output/images/featheros-x86_64.iso`.

To build an older 32-bit laptop image:

```sh
TARGET=i386 ./build.sh
```

To build inside Docker:

```sh
docker build -t featheros-builder .
docker run --rm -v "$PWD:/src" featheros-builder
```

## Test in QEMU

```sh
qemu-system-x86_64 -m 512 -cdrom work/buildroot/output/images/featheros-x86_64.iso \
  -nic user,model=virtio
```

Default login is `feather` with no password in the development image. Change this before distributing an image.

## Hardware target

The default profile is intended for machines with at least 512 MB RAM and a 1 GHz+ x86 CPU. For 256 MB devices, use the console profile in `configs/featheros-minimal_defconfig`, remove the X server packages, and keep only one virtual terminal.

## Project layout

- `build.sh` — reproducible Buildroot build entry point
- `configs/` — Buildroot configuration
- `overlay/` — files copied into the target root filesystem
- `Dockerfile` — portable build environment
- `work/` — generated build output; safe to delete and regenerate

This is a foundation rather than a finished commercial distribution. Hardware testing, signed updates, installer work, and a security review are still needed before production use.
