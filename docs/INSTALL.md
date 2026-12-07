# Installing gbOS

gbOS is currently distributed as bootable ISO files for 64-bit and 32-bit x86 computers.

## 1. Choose the correct ISO

- `gbOS-x86_64.iso` — most laptops made after 2007
- `gbOS-i386.iso` — older 32-bit laptops and netbooks

Download the ISO from the GitHub Actions artifact for the latest successful **Build gbOS** run.

## 2. Create a bootable USB

### Windows

Use Rufus:

1. Insert a USB drive of at least 4 GB.
2. Open Rufus.
3. Select the gbOS ISO.
4. Select the USB drive.
5. Choose **GPT** for modern UEFI computers or **MBR** for older BIOS computers.
6. Click **Start**.

The USB drive will be erased. Back up important files first.

### Linux

Find the USB device:

```sh
lsblk
```

Write the ISO. Replace `/dev/sdX` with the whole USB device, not a partition:

```sh
sudo dd if=gbOS-x86_64.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

For an old 32-bit computer, use `gbOS-i386.iso` instead.

## 3. Boot from the USB

1. Insert the USB into the target computer.
2. Restart it.
3. Open the boot menu, commonly with `F12`, `F9`, `Esc`, or `F2`.
4. Select the USB drive.
5. Choose the gbOS boot entry.

If the computer does not boot, try enabling **Legacy/CSM boot** or disabling **Secure Boot** in firmware settings.

## 4. Use gbOS

The development image uses:

- Username: `gbos`
- Password: none

The desktop provides a lightweight Openbox environment, terminal, networking tools, and SSH support.

Press `Ctrl+Alt+F2` to open a recovery console. Press `Ctrl+Alt+F1` to return to the main screen.

## 5. Important warning

**gbOS is an early-stage development project, not a finished production operating system.** It may have bugs, missing drivers, unstable features, or hardware compatibility problems. In rare cases, it could cause crashes, data loss, or unexpected behavior.

Test it from a spare USB drive or virtual machine first. Back up important files before using it, and do not install it on a computer containing data you cannot replace. You use development builds at your own risk.

