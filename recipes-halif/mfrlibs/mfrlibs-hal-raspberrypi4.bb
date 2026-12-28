DESCRIPTION = "mfrlibs implementation for RaspberryPi"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=175792518e4ac015ab6696d16c4f607e"

DEPENDS = "iarmmgrs-hal-headers iarmbus-headers libarchive"

SRC_URI = "${CMF_GITHUB_ROOT}/rdkvhal-mfrlibs-raspberrypi4;${CMF_GIT_SRC_URI_SUFFIX}"
S = "${WORKDIR}/git"

PROVIDES = "virtual/mfrlib"
RPROVIDES:${PN} = "virtual/mfrlib"

inherit cmake pkgconfig coverity

EXTRA_OECMAKE += " \
    -DENABLE_THERMAL_PROTECTION=ON \
    -DRDKMFRLIBS_INCLUDE_DIRS='${STAGING_INCDIR}/rdk/iarmmgrs-hal;${STAGING_INCDIR}/rdk/iarmbus' \
"

## Enable to limit mfrhal library runtime to single instance if required
#EXTRA_OECMAKE += "-DENABLE_SINGLE_INSTANCE_LOCK=ON"

do_install:append() {
    # Provide FlashApp script support; the FlashApp binary is installed by CMake
    install -d ${D}${bindir}
    install -m 0755 ${S}/FlashApp.sh ${D}${bindir}/FlashApp.sh
}

# FlashApp.sh: /bin/sh plus core shell utilities (date, tar, md5sum, sed, awk, df, stat, reboot, ...)
# Script fallback path needs util-linux losetup (--find --show --partscan, unsupported by busybox)
RDEPENDS:${PN} += " \
    ${VIRTUAL-RUNTIME_base-utils} \
    util-linux-losetup \
    util-linux-mount \
    util-linux-umount \
    util-linux-mountpoint \
"

# mfrGetSerializedData(BLUETOOTHMAC) runs `hciconfig -a`; FlashApp needs loop, ext4 and vfat support.
# Recommended so images still build when these are built into the kernel or Bluetooth is disabled.
RRECOMMENDS:${PN} += " \
    bluez5 \
    kernel-module-loop \
    kernel-module-ext4 \
    kernel-module-vfat \
"

FILES_SOLIBSDEV = ""
FILES:${PN} += "${libdir}/*.so ${bindir}/*"
INSANE_SKIP:${PN} += "dev-so"

