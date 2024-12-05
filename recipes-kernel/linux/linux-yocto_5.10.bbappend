FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

KBRANCH:sparc  = "v5.10/standard/base"
KMACHINE:sparc ?= "${MACHINE}"
SRCREV_machine:sparc ?= "393e225fe8ff80ecc47065235027ce1a7fcbb8e5"
COMPATIBLE_MACHINE:sparc = "^(gr740|gr765)"
LINUX_VERSION:sparc = "5.10.197"
KBUILD_DEFCONFIG:sparc = "sparc32_defconfig"
KERNEL_FEATURES:remove = "features/scsi/scsi-debug.scc  features/gpio/mockup.scc"
KERNEL_EXTRA_FEATURES = ""
SRC_URI:append:sparc =  " file://0001-sparc32-leon-Build-with-mcpu-leon3-for-SPARC_LEON.patch \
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
file://leon.cfg"

SRC_URI:append:gr740 =  " file://leon3.cfg"
SRC_URI:append:gr765 =  " file://leon5.cfg"

SRC_URI:append:gr765 =  " file://0036-Implemented-SafeSU-GR765-support.patch \
file://0037-sparc32-ftrace-lttng-support.patch \
file://leon5-perf.cfg"

SRC_URI:append:gr765 =  " file://leon-ftrace.cfg"

INITRAMFS_IMAGE:sparc = "${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', 'leon-core-image-initramfs', '', d)}"

# This code overload the kernel.bbclass code in order to avoid
# include of unarchived initramfs image into vmlinux
copy_initramfs:sparc() {
	echo "Copying initramfs into ./usr ..."
	# In case the directory is not created yet from the first pass compile:
	mkdir -p ${B}/usr
	# Find and use the first initramfs image archive type we find
	rm -f ${B}/usr/${INITRAMFS_IMAGE_NAME}.cpio.gz
	if [ -e "${INITRAMFS_DEPLOY_DIR_IMAGE}/${INITRAMFS_IMAGE_NAME}.cpio.gz" ]; then
		cp ${INITRAMFS_DEPLOY_DIR_IMAGE}/${INITRAMFS_IMAGE_NAME}.cpio.gz ${B}/usr/.
	fi
	# Verify that the above loop found a initramfs, fail otherwise
	[ -f ${B}/usr/${INITRAMFS_IMAGE_NAME}.cpio.gz ] && echo "Finished copy of initramfs into ./usr" || die "Could not find any ${INITRAMFS_DEPLOY_DIR_IMAGE}/${INITRAMFS_IMAGE_NAME}.cpio{.gz) for bundling; INITRAMFS_IMAGE_NAME might be wrong."
}

do_bundle_initramfs:sparc () {
	if [ ! -z "${INITRAMFS_IMAGE}" -a x"${INITRAMFS_IMAGE_BUNDLE}" = x1 ]; then
		echo "Creating a kernel image with a bundled initramfs..."
		copy_initramfs
		# Backing up kernel image relies on its type(regular file or symbolic link)
		tmp_path=""
		for imageType in ${KERNEL_IMAGETYPE_FOR_MAKE} ; do
			if [ -h ${KERNEL_OUTPUT_DIR}/$imageType ] ; then
				linkpath=`readlink -n ${KERNEL_OUTPUT_DIR}/$imageType`
				realpath=`readlink -fn ${KERNEL_OUTPUT_DIR}/$imageType`
				mv -f $realpath $realpath.bak
				tmp_path=$tmp_path" "$imageType"#"$linkpath"#"$realpath
			elif [ -f ${KERNEL_OUTPUT_DIR}/$imageType ]; then
				mv -f ${KERNEL_OUTPUT_DIR}/$imageType ${KERNEL_OUTPUT_DIR}/$imageType.bak
				tmp_path=$tmp_path" "$imageType"##"
			fi
		done
		use_alternate_initrd=CONFIG_INITRAMFS_SOURCE=${B}/usr/${INITRAMFS_IMAGE_NAME}.cpio.gz
		kernel_do_compile
		# Restoring kernel image
		for tp in $tmp_path ; do
			imageType=`echo $tp|cut -d "#" -f 1`
			linkpath=`echo $tp|cut -d "#" -f 2`
			realpath=`echo $tp|cut -d "#" -f 3`
			if [ -n "$realpath" ]; then
				mv -f $realpath $realpath.initramfs
				mv -f $realpath.bak $realpath
				ln -sf $linkpath.initramfs ${B}/${KERNEL_OUTPUT_DIR}/$imageType.initramfs
			else
				mv -f ${KERNEL_OUTPUT_DIR}/$imageType ${KERNEL_OUTPUT_DIR}/$imageType.initramfs
				mv -f ${KERNEL_OUTPUT_DIR}/$imageType.bak ${KERNEL_OUTPUT_DIR}/$imageType
			fi
		done
	fi
}
