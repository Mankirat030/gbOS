#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
BUILDROOT_VERSION="2024.02.10"
TARGET="${TARGET:-x86_64}"
BUILD_DIR="$ROOT_DIR/work/buildroot"
ARCHIVE="$ROOT_DIR/work/buildroot-${BUILDROOT_VERSION}.tar.xz"
URL="https://buildroot.org/downloads/buildroot-${BUILDROOT_VERSION}.tar.xz"

if [ "$(uname -s)" = "Darwin" ]; then
  echo "FeatherOS must be built on Linux, WSL2, or Docker." >&2
  exit 1
fi

mkdir -p "$ROOT_DIR/work"
if [ ! -d "$BUILD_DIR" ]; then
  if [ ! -f "$ARCHIVE" ]; then
    command -v curl >/dev/null 2>&1 && curl -L --fail --output "$ARCHIVE" "$URL" || wget -O "$ARCHIVE" "$URL"
  fi
  tar -xf "$ARCHIVE" -C "$ROOT_DIR/work"
  mv "$ROOT_DIR/work/buildroot-${BUILDROOT_VERSION}" "$BUILD_DIR"
fi

case "$TARGET" in
  x86_64) DEFCONFIG="featheros-x86_64_defconfig" ;;
  i386) DEFCONFIG="featheros-minimal_defconfig" ;;
  *) echo "Unsupported TARGET=$TARGET; use x86_64 or i386" >&2; exit 2 ;;
esac

make -C "$BUILD_DIR" O="$BUILD_DIR/output" BR2_EXTERNAL="$ROOT_DIR" "$DEFCONFIG"
make -C "$BUILD_DIR" O="$BUILD_DIR/output" -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)"

IMAGE="$BUILD_DIR/output/images/featheros-x86_64.iso"
if [ -f "$IMAGE" ]; then
  echo "Built $IMAGE"
else
  echo "Build completed. Images are in $BUILD_DIR/output/images/"
fi
