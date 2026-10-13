FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Skip package QA on sparc only, so other machines keep their signatures
python () {
    if d.getVar('TARGET_ARCH') == 'sparc':
        d.setVarFlag('do_package_qa', 'noexec', '1')
}
