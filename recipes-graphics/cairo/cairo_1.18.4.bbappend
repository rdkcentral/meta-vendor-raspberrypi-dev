SRC_URI[sha256sum] = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb"

PACKAGECONFIG:remove = "trace"
MULTILIB_SCRIPTS = "${@bb.utils.contains('PACKAGECONFIG', 'trace', '${PN}-perf-utils:${bindir}/cairo-trace', '', d)}"
PACKAGES:remove = "cairo-perf-utils"
LICENSE:${PN}-staticdev = "MPL-1.1 | LGPL-2.1-only"
LICENSE:${PN}-locale = "MPL-1.1 | LGPL-2.1-only"
