FILESEXTRAPATHS:prepend := "${THISDIR}/linux-yocto_5.10:"

KBRANCH:gr740  = "v5.10/standard/base"
KMACHINE:gr740 ?= "common-pc"
SRCREV_machine:gr740 ?= "393e225fe8ff80ecc47065235027ce1a7fcbb8e5"
COMPATIBLE_MACHINE:gr740 = "gr740"
LINUX_VERSION:gr740 = "5.10.197"
KBUILD_DEFCONFIG:gr740 = "sparc32_defconfig"
SRC_URI:append:gr740 =  " file://0001-sparc32-leon-Build-with-mcpu-leon3-for-SPARC_LEON.patch \
file://0002-sparc32-leon-Add-support-for-atomic-operations-with-.patch \
file://0003-sparc32-leon-Require-CAS-for-SMP.patch \
file://0004-sparc-optimize-MMU-fault-trap-entry.patch \
file://0005-sparc-leon-workaround-for-MMU-errata.patch \
file://0006-sparc-leon-Distinguish-between-IRQMP-and-IRQAMP-inte.patch \
file://0007-sparc32-leon-Flush-TLBs-of-other-CPUs-using-crosscal.patch \
file://0008-sparc32-Preserve-clone-syscall-flags-argument-for-re.patch \
file://0009-sparc32-Synchronize-user-stack-on-fork-and-clone.patch \
file://0010-sparc32-leon-Handle-self-clearing-FSR.ftt-when-savin.patch \
file://0011-sparc32-leon-Fix-description-of-SPARC_LEON-config-op.patch \
file://0012-sparc32-leon-Add-cpuinfo-for-LEON5-and-add-fpuinfo-f.patch \
file://0013-greth-Do-not-reset-GRETH-when-EDCL-is-active.patch \
file://0014-sparc32-leon-prevent-long-uart-fifo-discovery-loop.patch \
file://0015-sparc-Make-PAGE_NONE-a-valid-PTE.patch \
file://0016-spi-add-support-for-aeroflex-gaisler-spimctrl.patch \
file://0017-tty-serial-apbuart-Clear-error-and-break-bits-at-pro.patch \
file://0018-spi-spi-fsl-spi-Make-slvsel-register-chipselects-adh.patch \
file://0019-sparc32-leon-Align-flush-instructions-for-N2X.patch \
file://0020-sparc32-leon-Add-configuration-option-for-enabling-m.patch \
file://0021-sparc32-leon-Add-fixes-for-leon3ft-b2b-store-errata.patch \
file://0022-sparc32-leon-Remove-optimization-giving-b2bst-false-.patch \
file://0023-sparc32-leon-Add-erratafix-for-TN-0010.patch \
file://0024-sparc32-leon-Add-errata-fix-for-the-TN-0018-errata.patch \
file://0025-sparc32-leon-Support-futex-atomic-operations-on-SMP-.patch \
file://0026-phy-micrel-Add-phy_id-matching-for-KSZ9021GN.patch \
file://0028-sparc32-leon-Make-what-mcpu-to-be-used-configurable-.patch \
file://0029-drivers-perf-Add-driver-for-L4STAT-in-GR740-configur.patch \
file://0030-sparc32-leon-Call-install_leon_pmc-early-to-enable-p.patch \
file://0031-sparc32-leon-Use-banner-name-property-when-available.patch \
file://0032-tty-serial-apbuart-Fix-buffer-overrun-when-exceeding.patch \
file://0033-tty-serial-apbuart-Make-maximum-number-of-uarts-conf.patch \
file://0034-greth-Limit-usage-to-given-phy-address-when-fixed-ph.patch \
file://0035-Set-version-suffix-for-LEON-Linux-5.10-1.5-release.patch \
file://leon3.cfg "

# file://0027-sparc32-leon-Add-leon_defconfig.patch \
# file://0028-sparc32-leon-Make-what-mcpu-to-be-used-configurable-.patch

do_kernel_metadata:prepend() {
    # cp -f "${WORKDIR}/aaa" "${S}/arch/${ARCH}/configs/${KBUILD_DEFCONFIG}"
}

# Set the INITRAMFS_IMAGE_PATH dynamically
INITRAMFS_IMAGE_PATH="${INITRAMFS_DEPLOY_DIR_IMAGE}/${INITRAMFS_IMAGE_NAME}.${INITRAMFS_FSTYPES}"

do_update_initramfs_source() {
# Specify the path to the INITRAMFS
    # Ensure your custom configuration file is copied
    if [ -f ${INITRAMFS_IMAGE_PATH} ]
    then
        echo "CONFIG_INITRAMFS_SOURCE=\"${INITRAMFS_IMAGE_PATH}\"" >> ${B}/.config
    fi
    # sed -i "s/^CONFIG_INITRAMFS_SOURCE=.*/CONFIG_INITRAMFS_SOURCE=\"${INITRAMFS_IMAGE_PATH//\"/\\\"}\"/" ${B}/.config
}

do_update_initramfs_source[depends] += "linux-yocto:do_kernel_configme"
do_update_initramfs_source[depends] += "leon-core-image-initramfs:do_package"

INITRAMFS_IMAGE = "leon-core-image-initramfs"
