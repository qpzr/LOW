#!/bin/bash
# 产品定制：在 feeds 安装完成之后、加载 .config 之前，于 OpenWrt 源码根目录执行。
# 第三方仓库 clone 到 package/（软件包）或 tmp/sources/（只用其中的脚本），release 说明会记录它们的提交。

echo '修改机器名称'
sed -i 's/LEDE/G-DOCK/g' package/base-files/files/bin/config_generate
 
echo '修改网关地址'
sed -i 's/192.168.1.1/192.168.7.1/g' package/base-files/files/bin/config_generate
 
echo '去除默认bootstrap主题'
sed -i '/set luci.main.mediaurlbase=\/luci-static\/bootstrap/d' feeds/luci/themes/luci-theme-bootstrap/root/etc/uci-defaults/30_luci-theme-bootstrap
 
echo '修改wifi名称'
sed -i 's/LEDE/G-DOCK/g' package/kernel/mac80211/files/lib/wifi/mac80211.sh

#echo 'Turboacc设置'
#sed -i 's/5.10/6.18/g' target/linux/ipq40xx/Makefile
#sed -i 's/LUCI_EXTRA_DEPENDS/d' feeds/luci/applications/luci-app-adguardhome/Makefile

echo '去吧皮卡丘'

cd package
echo 'luci-app-AdGuardHome'
rm -rf ./net/adguardhome
rm -rf ../feeds/luci/applications/luci-app-adguardhome
git clone https://github.com/terrytyc/luci-app-adguardhome luci-app-adguardhome
#git clone https://github.com/Lienol/openwrt-package 1 
#mv -f ./1/other/luci-app-adguardhome ./luci-app-adguardhome
#rm -rf ./1

echo '最新argon主题'
rm -rf ../feeds/luci/applications/luci-app-argon-config
rm -rf ../feeds/luci/themes/luci-theme-argon
git clone https://github.com/jerrykuku/luci-theme-argon luci-theme-argon
