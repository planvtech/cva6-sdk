#! /bin/sh
#
# KR260: CVA6 has no SD card. The PS loads fw_payload.bin (OpenSBI + U-Boot)
# and fitImage.itb into CVA6 DRAM over JTAG, so only the FIT image is built
# here (same FIT layout as the other boards, no sdcard.img).
#
# Paths are relative to the buildroot directory.

set -e

ITS_TEMPLATE_FILE=../fitImage.its.template
ITS_FILE=$BINARIES_DIR/fitImage.its
FIT_BINARY_NAME=$BINARIES_DIR/fitImage.itb

if ! grep -q '^BR2_RISCV_64=y' ${BR2_CONFIG}; then
    echo "KR260: only XLEN=64 is supported"
    exit 1
fi

sed -e "s/%IMAGE_NAME%/CV64A6Linux/" \
    -e "s/%KERNEL_LOAD_ADDRESS%/0x80200000/" \
    -e "s/%KERNEL_ENTRY_ADDRESS%/0x80200000/" \
    -e "s;%BINARIES_DIR%;${BINARIES_DIR};" \
    $ITS_TEMPLATE_FILE > $ITS_FILE

${HOST_DIR}/bin/mkimage -f $ITS_FILE $FIT_BINARY_NAME
