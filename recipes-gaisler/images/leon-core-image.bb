inherit core-image
inherit ramimage

DISTRO_FEATURES:remove = "https"

IMAGE_FSTYPES:append = " ramimage"

# Demo and GDB test applications, always part of the rootfs
IMAGE_INSTALL:append = " demo gdbtest"
