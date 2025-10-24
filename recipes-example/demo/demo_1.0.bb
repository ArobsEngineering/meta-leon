FILESEXTRAPATHS:prepend := "${THISDIR}:"

SUMMARY = "Simple Demo C program"
DESCRIPTION = "A basic C application used for performance / tracing demonstration"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://demo.c;beginline=1;endline=21;md5=861b2167fca410406fb1737ed2025a39"

SRC_URI = "file://demo.c"

S = "${WORKDIR}"

DEPENDS += "lttng-ust"

inherit pkgconfig
export PKG_CONFIG='pkg-config'

do_package_qa[noexec] = "1"

do_compile() {
    ${CC} ${CFLAGS} -pg -finstrument-functions `${PKG_CONFIG} --cflags --libs lttng-ust` demo.c -o demo
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 demo ${D}${bindir}/demo
}
