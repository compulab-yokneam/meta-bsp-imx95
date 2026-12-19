FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

DESCRIPTION = "Enable IMX219, IMX477 and IMX258 Camera Module in libcamera for i.MX95"

SRC_URI:append = " \
        file://0001-Add-imx477.patch \
        file://0002-Add-imx258.patch \
"
