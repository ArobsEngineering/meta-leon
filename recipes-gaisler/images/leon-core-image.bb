inherit core-image
inherit ramimage

DISTRO_FEATURES:remove = "https"

IMAGE_FSTYPES:append = " ramimage"
