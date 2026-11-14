SUMMARY = "Deterministic test program for GDB and gdbserver"
DESCRIPTION = "Small multi-threaded C program with a 5-level call chain, built -O0 -g, \
plus the gdb session scripts used by the GDB and gdbserver debug-session tests."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://gdbtest.c \
           file://session_native.gdb \
           file://session_body.gdb \
"

S = "${WORKDIR}"

# Keep the debug info in the installed binary, so gdb works on the target
# without the -dbg package (the image has no package manager).
INHIBIT_PACKAGE_STRIP = "1"
INHIBIT_PACKAGE_DEBUG_SPLIT = "1"

do_compile() {
    ${CC} ${CFLAGS} -O0 -U_FORTIFY_SOURCE -pthread gdbtest.c ${LDFLAGS} -o gdbtest
}

do_install() {
    install -d ${D}${bindir} ${D}${datadir}/gdbtest
    install -m 0755 gdbtest ${D}${bindir}/gdbtest
    # Source for gdb "list" and source lines, and the session scripts
    install -m 0644 gdbtest.c session_native.gdb session_body.gdb ${D}${datadir}/gdbtest/
}

FILES:${PN} += "${datadir}/gdbtest"
