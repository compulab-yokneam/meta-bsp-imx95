DESCRIPTION = "Enable IMX477 Camera Module in neo-ipa-uguzzi for i.MX95"

SRC_IMX477 = "git://github.com/nxp-imx-support/imx-camera-sw-pack-source.git;protocol=https"
SRC_BRANCH_IMX477 = "LF6.18.2_1.0.0"

SRC_URI += " \
        ${SRC_IMX477};branch=${SRC_BRANCH_IMX477};destsuffix=src_imx477;fsl-eula=true;name=imx477;subpath=imx95-camera-sw-pack-imx477/i.MX95-19mmx19mm-EVK \
"
SRCREV_FORMAT = "imx477"
SRCREV_imx477 = "a1bba481f39c7bc177893ba3262d7d892d2e9a57"

S_IMX477 = "${UNPACKDIR}/src_imx477/neo-ipa-uguzzi"

do_configure:prepend() {
    cp ${S_IMX477}/database_imx477_3840_2160.bin ${S}/data/
}
