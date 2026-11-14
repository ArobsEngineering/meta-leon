
inherit core-image

IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"

# Demo and GDB test applications, always part of the rootfs
IMAGE_INSTALL:append = " demo gdbtest"
