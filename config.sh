echo '修改自定义.config设置'
cat > .config <<'CONFIG'
CONFIG_TARGET_ipq40xx=y
CONFIG_TARGET_ipq40xx_generic=y
CONFIG_TARGET_ipq40xx_generic_DEVICE_p2w_r619ac-128m=y
#
CONFIG_PACKAGE_ipv6helper=y
#
# USB与存储相关支持
#
CONFIG_PACKAGE_kmod-usb-common=n
CONFIG_PACKAGE_kmod-usb-core=n
CONFIG_PACKAGE_kmod-usb-dwc3=n
CONFIG_PACKAGE_kmod-usb-dwc3-qcom=n
CONFIG_PACKAGE_kmod-usb-roles=n
CONFIG_PACKAGE_kmod-usb-xhci-hcd=n
CONFIG_PACKAGE_kmod-usb3=n
#
# 主题
#
CONFIG_PACKAGE_luci-theme-argon=y
#CONFIG_PACKAGE_luci-theme-argon-config=y
CONFIG_PACKAGE_luci-theme-design=n
CONFIG_PACKAGE_luci-app-design-config=n
#
# 不要不要 胡搞瞎搞
#
CONFIG_PACKAGE_ddns-scripts=n
CONFIG_PACKAGE_ddns-scripts_dnspod=n
CONFIG_PACKAGE_luci-app-ddns=n
CONFIG_PACKAGE_luci-app-adguardhome=y
CONFIG_PACKAGE_luci-app-ddns-go=n
CONFIG_PACKAGE_luci-app-ramfree=y
CONFIG_PACKAGE_luci-app-firewall=y
CONFIG_PACKAGE_luci-app-mwan3=n
CONFIG_PACKAGE_luci-app-syncdial=n
CONFIG_PACKAGE_luci-app-ttyd=n
CONFIG_PACKAGE_lscpu=n
CONFIG_PACKAGE_luci-app-cpufreq=y
CONFIG_PACKAGE_luci-app-uhttpd=n
CONFIG_PACKAGE_luci-app-upnp=y
CONFIG_PACKAGE_luci-app-wifischedule=n
#
# 不要不要 乱七八糟
#
CONFIG_PACKAGE_luci-app-arpbind=n
CONFIG_PACKAGE_luci-app-autoreboot=n
CONFIG_PACKAGE_luci-app-filetransfer=n
CONFIG_PACKAGE_luci-app-nlbwmon=n
CONFIG_PACKAGE_luci-app-vlmcsd=n
CONFIG_PACKAGE_luci-app-vsftpd=n
CONFIG_PACKAGE_ddns-scripts_aliyun=n
CONFIG_PACKAGE_block-mount=n
CONFIG_PACKAGE_luci-app-wol=n
CONFIG_PACKAGE_luci-app-etherwake=n
CONFIG_PACKAGE_coremark=n
CONFIG
