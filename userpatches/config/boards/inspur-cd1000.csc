# Rockchip RK3528 Inspur CD1000 TV Box
BOARD_NAME="Inspur CD1000"
BOARD_VENDOR="inspur"
BOARDFAMILY="rk35xx"
BOARD_MAINTAINER=""
INTRODUCED="2026"
BOOTCONFIG="rock-2-rk3528_defconfig"
KERNEL_TARGET="current,edge"
KERNEL_TEST_TARGET="current"
FULL_DESKTOP="no"
BOOT_LOGO="desktop"
BOOT_FDT_FILE="rockchip/rk3528-cd1000.dtb"
BOOT_SCENARIO="spl-blobs"
IMAGE_PARTITION_TABLE="gpt"
BOOTFS_TYPE="ext4"
BOOTSIZE="512"

# RK3528 主线内核调试串口为 UART0 (ttyS0)，不是 rk35xx 默认的 ttyS2
# 同时指定主线 U-Boot 所需的最新版 DDR/BL31 固件
DDR_BLOB="rk35/rk3528_ddr_1056MHz_v1.14.bin"
BL31_BLOB="rk35/rk3528_bl31_v1.21.elf"

# 启用官方内置的 AIC8800 SDIO 驱动扩展（自动适配你当前这台机器的 AIC8800D80）
AIC8800_TYPE="sdio"
enable_extension "radxa-aic8800"

function post_family_config__inspur_cd1000_mainline() {
	declare -g SERIALCON="ttyS0"
	declare -g BOOTDELAY=1
	declare -g BOOTSOURCE="https://github.com/u-boot/u-boot.git"
	declare -g BOOTBRANCH="branch:master"
	declare -g BOOTPATCHDIR="none"
	declare -g UBOOT_TARGET_MAP="BL31=${RKBIN_DIR}/${BL31_BLOB} ROCKCHIP_TPL=${RKBIN_DIR}/${DDR_BLOB};;idbloader.img u-boot.itb"
	display_alert "$BOARD" "Using latest mainline u-boot (${BOOTBRANCH}, rock-2-rk3528_defconfig) and SERIALCON=${SERIALCON}" "info"
}
