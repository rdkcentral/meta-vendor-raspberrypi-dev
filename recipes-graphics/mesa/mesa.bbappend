FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = "${@' file://0001-c11-use-glibc-once-flag-mesa-22.0.3.patch' if d.getVar('PV') == '22.0.3' else ''}"
SRC_URI:remove = "${@'file://0001-freedreno-don-t-encode-build-path-into-binaries.patch file://0001-gallivm-Fix-armhf-build-against-LLVM-22.patch' if d.getVar('PV') == '22.0.3' else ''}"
SRC_URI:append = "${@' file://0001-freedreno-don\'t-encode-build-path-into-binaries-mesa-22.0.3.patch file://0001-gallivm-Fix-armhf-build-against-LLVM-22-mesa-22.0.3.patch' if d.getVar('PV') == '22.0.3' else ''}"
EXTRA_OEMESON:remove = "${@'-Dvulkan-manifest-per-architecture=false' if d.getVar('PV') == '22.0.3' else ''}"
PACKAGECONFIG:remove = "${@'expat imagination opencl teflon video-codecs xmlconfig' if d.getVar('PV') == '22.0.3' else ''}"
# The shared PACKAGECONFIG mappings still emit disable arguments for omitted flags.
PACKAGECONFIG_CONFARGS:remove = "${@'-Dexpat=disabled -Dimagination-srv=false -Dgallium-rusticl=false -Dteflon=false -Dvideo-codecs=' + chr(39) * 2 + ' -Dxmlconfig=disabled' if d.getVar('PV') == '22.0.3' else ''}"
DEPENDS:append = "${@' expat' if d.getVar('PV') == '22.0.3' else ''}"
GALLIUMDRIVERS_SOFTPIPE = "${@',swrast' if d.getVar('PV') == '22.0.3' else ',softpipe'}"
PACKAGECONFIG_CONFARGS:remove = "${@'-Dglvnd=enabled -Dglvnd=disabled' if d.getVar('PV') == '22.0.3' else ''}"
PACKAGECONFIG_CONFARGS:append = "${@' -Dglvnd=' + ('true' if 'glvnd' in (d.getVar('PACKAGECONFIG') or '').split() else 'false') if d.getVar('PV') == '22.0.3' else ''}"
PACKAGECONFIG_CONFARGS:remove = "${@'-Dvulkan-drivers=' + d.getVar('VULKAN_DRIVERS').strip(',') if d.getVar('PV') == '22.0.3' and 'vulkan' in (d.getVar('PACKAGECONFIG') or '').split() else ''}"
PACKAGECONFIG_CONFARGS:append = "${@' -Dvulkan-drivers=' + d.getVar('VULKAN_DRIVERS').replace(chr(44) + 'gfxstream', '').replace(chr(44) + 'virtio', chr(44) + 'virtio-experimental').strip(',') if d.getVar('PV') == '22.0.3' and 'vulkan' in (d.getVar('PACKAGECONFIG') or '').split() else ''}"

python __anonymous() {
    if d.getVar("PV") == "22.0.3":
        d.setVarFlag("SRC_URI", "sha256sum", "9f2b30f5276a9abaf71aafc6979685e2636189de1a87aea2c9e69744a6d0ebb9")
}
