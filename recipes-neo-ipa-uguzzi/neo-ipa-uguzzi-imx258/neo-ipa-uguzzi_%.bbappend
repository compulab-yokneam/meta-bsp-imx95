DESCRIPTION = "Enable IMX258 Camera Module in neo-ipa-uguzzi for i.MX95"

SRC_IMX258 = "git://github.com/nxp-imx-support/imx-camera-sw-pack-source.git;protocol=https"
SRC_BRANCH_IMX258 = "LF6.18.2_1.0.0"

SRC_URI += " \
        ${SRC_IMX258};branch=${SRC_BRANCH_IMX258};destsuffix=src_imx258;fsl-eula=true;name=imx258;subpath=imx95-camera-sw-pack-imx258/i.MX95-19mmx19mm-EVK \
"
SRCREV_FORMAT = "imx258"
SRCREV_imx258 = "a1bba481f39c7bc177893ba3262d7d892d2e9a57"

S_IMX258 = "${UNPACKDIR}/src_imx258/neo-ipa-uguzzi"

do_configure:prepend() {
    cp ${S_IMX258}/database_imx258_1920_1080.bin ${S}/data/
    cp ${S_IMX258}/database_imx258_3840_2160.bin ${S}/data/
}
