FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PACKAGECONFIG = "curl"
EXTRA_OECONF::remove = "--with-gnutls=${STAGING_LIBDIR}/../"