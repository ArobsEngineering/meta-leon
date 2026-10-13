# Define the RAM image type (ramimage) used for booting Gaisler board

do_image_ramimage[depends] += "mklinuximg-native:do_populate_sysroot"
do_image_ramimage[depends] += "linux-yocto:do_deploy"

DEPENDS:append = " mklinuximg-native gcc-cross-sparc linux-yocto"

GAISLER_MKIMAGE_NFS_CMDLINE ?= "console=ttyS0,38400 root=/dev/nfs nfsroot=192.168.0.1:/home/exports/nfsroot,nolock,tcp,vers=3 rw ip=192.168.0.31:192.168.0.1::255.255.255.0:leon:eth0:none:192.168.0.1"
GAISLER_MKIMAGE_INITRAMFS_CMDLINE ?= "console=ttyS0,38400 root=/dev/ram0"
GAISLER_MKIMAGE_BASE_ADDRESS ?= "0"

GAISLER_LINUX_CMDLINE ?= "${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', '${GAISLER_MKIMAGE_INITRAMFS_CMDLINE}', '${GAISLER_MKIMAGE_NFS_CMDLINE}', d)}"
GAISLER_LINUX_IMAGE ?= "${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', '${DEPLOY_DIR_IMAGE}/vmlinux-initramfs-${MACHINE}.bin', '${DEPLOY_DIR_IMAGE}/vmlinux-${MACHINE}.bin', d)}"
GAISLER_LINUX_RAMIMAGE ?= "${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', '${DEPLOY_DIR_IMAGE}/${IMAGE_BASENAME}-initramfs-${MACHINE}.ram', '${DEPLOY_DIR_IMAGE}/${IMAGE_BASENAME}-${MACHINE}.ram', d)}"

# Per-build scratch dir: a shared /tmp/mklinuximg gets stale w.r.t. the pseudo
# database of another build and makes pseudo abort the assembler.
MKLINUXIMG_TMPDIR = "${WORKDIR}/mklinuximg"

# Function to create the custom image
IMAGE_CMD:ramimage() {
    rm -rf "${MKLINUXIMG_TMPDIR}"
    export MKLINUXIMG_TMPDIR="${MKLINUXIMG_TMPDIR}"
    CFLAGS="-I${MKLINUXIMG_TMPDIR}/include -I${STAGING_BINDIR_TOOLCHAIN}/../include -I${STAGING_INCDIR}/linux -I${STAGING_INCDIR}" \
    CROSS_COMPILE=${STAGING_BINDIR_TOOLCHAIN}/sparc-poky-linux- \
    mklinuximg "${GAISLER_LINUX_IMAGE}" "${GAISLER_LINUX_RAMIMAGE}" \
        -base "${GAISLER_MKIMAGE_BASE_ADDRESS}" -cmdline "${GAISLER_LINUX_CMDLINE}" -mcpu -
}

