
inherit native

SUMMARY = "mklinuximg: LEON Linux RAM Loader"
DESCRIPTION = "Supports Linux Kernels: 2.6.36 and later. Supports LEON SPARCv7 and SPARCv8 with/out hardware FPU"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"

SRC_URI = "https://www.gaisler.com/anonftp/linux/linux-2.6/kernel/mklinuximg-${PV}.tar.bz2 \
           file://0001-Disable-position-independent-code.patch \
           file://0002-Fixed-build-pseudo-abort-caused-by-temp-dir-usage.patch"
SRC_URI[md5sum] = "21a7954644b9a88412fb803ee2fbff2a"
SRC_URI[sha256sum] = "38c172161e0f3dbead5387d2abfe6cb9f9494fb5bc42eb5dcbc498a5a2ffbaac"

# Specify the directory inside the tarball where the source files are located, if not in the root
S = "${WORKDIR}/mklinuximg-${PV}"

do_install() {
    install -d ${D}${bindir}
    cp -r ${WORKDIR}/mklinuximg-${PV}/* ${D}${bindir}
}

do_populate_sysroot[depends] = ""
do_configure[noexec] = "1"
do_compile[noexec] = "1"
do_package_write_rpm[noexec] = "1"
# deltask do_populate_sysroot

PACKAGES = "${PN}"
FILES:${PN} += "${S}/mklinuximg"