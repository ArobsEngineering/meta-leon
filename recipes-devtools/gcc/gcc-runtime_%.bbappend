FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# By default goes with sparc v9 if the CPU is not specified
EXTRA_OECONF:append:sparc = " --with-cpu=leon3 "

# libitm requires sparc v9 support
RUNTIMELIBITM:sparc = ""
