# GR7xx common machine configuration
require conf/machine/include/tune-leon.inc

KERNEL_IMAGETYPE = "vmlinux"

PREFERRED_PROVIDER_virtual/kernel ?= "linux-yocto"
PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot"
PREFERRED_VERSION_linux-yocto ?= "5.10%"

SERIAL_CONSOLE = "115200 ttyS0"

PREFERRED_VERSION_qemu = "8.2.1"
PREFERRED_VERSION_qemu-native = "8.2.1"
PREFERRED_VERSION_meson = "1.3.1"
PREFERRED_VERSION_meson-native = "1.3.1"
PREFERRED_VERSION_nativesdk-meson = "1.3.1"
PREFERRED_VERSION_qemu-system-native = "8.2.1"
PREFERRED_VERSION_nativesdk-qemu = "8.2.1"
PREFERRED_VERSION_qemu-helper-native = "1.0+leon"
PREFERRED_VERSION_nativesdk-qemu-helper = "1.0+leon"
# Selects gdb, gdb-cross and gdb-cross-canadian together (see tcmode-default.inc),
# so the host-side gdb matches the target gdbserver.
GDBVERSION ?= "15.1"

QEMU_OPTIONS:append:class-target = " -cpu LEON3"