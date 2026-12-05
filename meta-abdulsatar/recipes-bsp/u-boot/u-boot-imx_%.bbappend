# Workaround: meta-freescale doesn't provide efitools-native (cert-to-efi-sig-list),
# needed when CONFIG_EFI_CAPSULE_AUTHENTICATE=y. See training/upstream-bugs.md #3.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " \
    file://0001-Added-custom-print-message-in-u-boot.patch \
    file://disable-capsule-auth.cfg \
    file://ungwana.cfg \
"
