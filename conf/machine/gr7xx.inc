# GR7xx common machine configuration
require conf/machine/include/tune-leon.inc

KERNEL_IMAGETYPE = "vmlinux"

PREFERRED_PROVIDER_virtual/kernel ?= "linux-yocto"
PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot"

SERIAL_CONSOLE = "115200 ttyS0"

PREFERRED_VERSION_qemu = "8.2.1"
PREFERRED_VERSION_qemu-native = "8.2.1"
PREFERRED_VERSION_meson = "1.3.1"
PREFERRED_VERSION_gdb = "15.1"

QEMU_OPTIONS:append:class-target = " -cpu LEON3"