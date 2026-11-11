# meta-yourlayer/recipes-devtools/gdb/gdb_%.bbappend
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

inherit ${@'ptest' if d.getVar('TARGET_ARCH') == 'sparc' else ''}

# Skip package QA on sparc only, so other machines keep their signatures
python () {
    if d.getVar('TARGET_ARCH') == 'sparc':
        d.setVarFlag('do_package_qa', 'noexec', '1')
}

# Install the testsuite and a runner
SRC_URI:append:sparc = " file://run-ptest"
SRC_URI:append:sparc = " file://gdb-execute-test.sh"
SRC_URI:append:sparc = " file://gdb-execute-suite.sh"
SRC_URI:append:sparc = " file://gdb-suites.txt"
SRC_URI:append:sparc = " file://gdb-execute-summary-report.sh"
SRC_URI:append:sparc = " file://0010-testsuite-Ignore-readelf-warnings-in-prelink_no.patch"

RDEPENDS:${PN}-ptest:append:sparc = " dejagnu expect tcl bash coreutils gdb gdbserver gmp mpfr"
# break-interp.exp needs ldd
RDEPENDS:${PN}-ptest:append:sparc = " ldd"
# charset.exp needs these iconv modules
RDEPENDS:${PN}-ptest:append:sparc = " glibc-gconv-ibm1047 glibc-gconv-ebcdic-us glibc-gconv-utf-16 glibc-gconv-utf-32"

do_install_ptest:sparc() {
    # Put the testsuite under ${PTEST_PATH}
    install -d ${D}${PTEST_PATH}/gdb/

    # Copy full GDB source tree to ptest directory
    cp -r ${S} ${D}${PTEST_PATH}/gdb-${PV}/

    # Install the test runner and scripts
    install -m 0755 ${WORKDIR}/run-ptest ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/run-ptest
    install -m 0755 ${WORKDIR}/gdb-execute-test.sh ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/gdb-execute-test.sh
    install -m 0755 ${WORKDIR}/gdb-execute-suite.sh ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/gdb-execute-suite.sh
    install -m 0755 ${WORKDIR}/gdb-execute-summary-report.sh ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/gdb-execute-summary-report.sh
    install -m 0644 ${WORKDIR}/gdb-suites.txt ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/gdb-suites.txt

    # remove the blocking testsuites
    rm $(find ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/ -name "huge.exp")
    rm $(find ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/ -name "checkpoint.exp")
    rm $(find ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/ -name "checkpoint-ns.exp")

    # Add the leon board configuration
    cat > ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/boards/leon.exp <<'EOF'
load_board_description "local-board"
set_board_info compiler "[find_gcc]"
EOF

    # Add the leon gdbserver configuration
    cat > ${D}${PTEST_PATH}/gdb-${PV}/gdb/testsuite/boards/leon-remote.exp <<'EOF'
load_generic_config "gdbserver"
load_board_description "local-board"

# This gdbserver can only run a process once per session.
set_board_info gdb,do_reload_on_run 1

set_board_info use_gdb_stub 1
set_board_info exit_is_reliable 1

# We will be using the standard GDB remote protocol.
set_board_info gdb_protocol "remote"

process_multilib_options ""

# The default compiler for this target.
set_board_info compiler "[find_gcc]"

# Test the copy of gdbserver in the build directory.
set_board_info gdb_server_prog "/usr/bin/gdbserver"

# gdbserver does not intercept target file operations and perform them
# on the host.
set_board_info gdb,nofileio 1

# The predefined TSVs in GDBserver.
set_board_info gdb,predefined_tsv "\\\$trace_timestamp"

set GDBFLAGS "${GDBFLAGS} -iex \"set auto-connect-native-target off\""
EOF
}
