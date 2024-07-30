DEFAULTTUNE ?= "leon3"

require sparc/arch-sparc.inc
TUNE_PKGARCH = "${TUNE_PKGARCH_tune-${DEFAULTTUNE}}"

TUNEVALID[leon3] = "Enable LEON3 specific processor optimizations"
TUNE_CCARGS += "${@bb.utils.contains("TUNE_FEATURES", "leon3", "-mcpu=leon3", "", d)}"

TUNEVALID[leon5] = "Enable LEON5 specific processor optimizations"
TUNE_CCARGS += "${@bb.utils.contains("TUNE_FEATURES", "leon5", "-mcpu=leon5", "", d)}"


AVAILTUNES += "leon3 leon5"

TUNE_FEATURES:tune-leon3 = "v8 m32 leon3"
TUNE_PKGARCH_tune-leon3 = "leon3"
PACKAGE_EXTRA_ARCHS:tune-leon3 = "${PACKAGE_EXTRA_ARCHS_tune-sparc} leon3"

TUNE_FEATURES:tune-leon5 = "v8 m32 leon5"
TUNE_PKGARCH_tune-leon5 = "leon5"
PACKAGE_EXTRA_ARCHS:tune-leon5 = "${PACKAGE_EXTRA_ARCHS_tune-sparc} leon5"

TARGET_ARCH = "sparc"