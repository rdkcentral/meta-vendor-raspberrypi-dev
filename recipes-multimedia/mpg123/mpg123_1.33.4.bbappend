FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

python __anonymous() {
    if d.getVar("PV") == "1.29.3":
        d.setVarFlag("SRC_URI", "sha256sum", "963885d8cc77262f28b77187c7d189e32195e64244de2530b798ddf32183e847")
        d.appendVar("SRC_URI", " file://0001-fix-posix-signal-handler-types.patch")
}
