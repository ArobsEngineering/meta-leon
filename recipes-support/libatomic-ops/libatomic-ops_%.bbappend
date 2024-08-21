FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Add AO_NO_SPARC_V9 macro during configuration
EXTRA_OECONF:append:sparc = " CFLAGS='-DAO_NO_SPARC_V9'"
