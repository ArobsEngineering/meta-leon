inherit core-image
inherit ramimage

DISTRO_FEATURES:remove = "https"

# IMAGE_FSTYPES = "cpio.gz"
IMAGE_FSTYPES = "cpio.gz ramimage"