# gbOS Features and User Guide

## What gbOS is

gbOS is a lightweight Linux operating system made by **Mankirat030** for older laptops, netbooks, thin clients, and low-power x86 computers.

## Included features

- Linux kernel through Buildroot
- BusyBox system utilities and musl C library
- x86_64 desktop image and i386 minimal image
- Openbox lightweight desktop, Xorg, and XTerm
- Wi-Fi support and NetworkManager
- SSH server through Dropbear
- Legacy BIOS and UEFI boot support
- Read-only root filesystem
- Recovery console on virtual terminals
- QEMU testing support
- Automated ISO builds through GitHub Actions

## Suggested hardware

### Desktop image

- 512 MB RAM minimum; 1 GB recommended
- 1 GHz or faster x86_64 processor
- 4 GB storage minimum

### Minimal image

- 256 MB RAM target
- Older 32-bit x86 processors
- 2 GB storage minimum

## Building gbOS

Build on Linux or WSL2:

```sh
./build.sh
```

The ISO is generated in `work/buildroot/output/images/`. GitHub Actions publishes it as an artifact named `gbOS-x86_64`.

## Testing in QEMU

```sh
qemu-system-x86_64 -m 512 -cdrom gbos-x86_64.iso -nic user,model=virtio
```

## Installing to USB

Replace `/dev/sdX` with the correct USB device:

```sh
sudo dd if=gbos-x86_64.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

This erases the selected USB drive. Verify the device name first.

## First login

- Username: `gbos`
- Password: none in the development image

Set a password and disable development access before distributing the OS.

gbOS is an early development distribution. Hardware compatibility, secure updates, installer support, and security hardening are still in progress.

