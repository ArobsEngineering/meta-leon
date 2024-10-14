FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# The libseccomp doesn't support SPARC architecture.
# This library is required when `https` is enabled:
# libmicrohttpd -> gnutls -> libseccomp
PACKAGECONFIG:sparc = "curl"
EXTRA_OECONF:remove:sparc = "--with-gnutls=${STAGING_LIBDIR}/../"