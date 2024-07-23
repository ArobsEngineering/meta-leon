# Define the RAM image type used for booting Gaisler board
IMAGE_TYPES += "ramimage"

do_image:ramimage[depends] += "mklinuximg-native:do_populate_sysroot"

DEPENDS:append = " mklinuximg-native gcc-cross-sparc"

MKIMAGE_CMDLINE = "console=ttyS0,38400 root=/dev/nfs nfsroot=192.168.0.81:/home/exports/nfsroot,nolock,tcp,vers=3 ip=192.168.0.31:192.168.0.81::255.255.255.0:leon:eth0:none:192.168.0.81"

# Function to create the custom image
IMAGE_CMD:ramimage() {
    CFLAGS="-I/tmp/mklinuximg/include -I${STAGING_BINDIR_TOOLCHAIN}/../include -I${STAGING_INCDIR}/linux -I${STAGING_INCDIR}" CROSS_COMPILE=${STAGING_BINDIR_TOOLCHAIN}/sparc-poky-linux- mklinuximg "${DEPLOY_DIR_IMAGE}/vmlinux" "${DEPLOY_DIR_IMAGE}/image.ram" -base 0 -cmdline "${MKIMAGE_CMDLINE}" -mcpu -
    cp "${DEPLOY_DIR_IMAGE}/image.ram" ${IMGDEPLOYDIR}/${IMAGE_NAME}${IMAGE_NAME_SUFFIX}.image.ram
}

# Ensure the image type is recognized
COMPRESSIONTYPES .= " ramimage"
IMAGE_FSTYPES += "ramimage"
