FILESEXTRAPATHS:prepend := "${THISDIR}:"

SUMMARY = "Simple Demo C program"
DESCRIPTION = "A basic C application used for performance / tracing demonstartion"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://demo.c;beginline=1;endline=21;md5=861b2167fca410406fb1737ed2025a39"

SRC_URI = "file://demo.c"

S = "${WORKDIR}"

do_package_qa[noexec] = "1"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} -o demo demo.c
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 demo ${D}${bindir}/demo
}
