
#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
#echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default
#echo 'src-git fluent https://github.com/LazuliKao/luci-theme-fluent.git;package' >>feeds.conf.default
#echo 'src-git fluent https://github.com/DevOpenWrt/luci-theme-fluent.git;ucode' >>feeds.conf.default

# Add luci-theme-vantage
# git clone https://github.com/anothaDev/luci-theme-vantage.git package/luci-theme-vantage
# git clone https://github.com/danety/luci-app-xupnpd.git package/luci-app-xupnpd

# 移除旧的feed方式，直接clone ucode分支
rm -rf package/luci-theme-fluent
git clone -b ucode https://github.com/LazuliKao/luci-theme-fluent.git package/luci-theme-fluent

# ==========新增 maofan 主题&app 克隆================
rm -rf package/luci-theme-maofan
rm -rf package/luci-app-maofan
#git clone https://github.com/maofan/openwrt-luci-theme-maofan.git package/luci-theme-maofan
#git clone https://github.com/maofan/openwrt-luci-app-maofan.git package/luci-app-maofan
git clone --depth=1 --branch package https://github.com/LazuliKao/luci-theme-fluent.git /tmp/fluent
cp -a /tmp/fluent/luci-theme-fluent package/
# =================================================

git clone https://github.com/danety/luci-app-xupnpd.git package/luci-app-xupnpd

#添加luci-app-airoha-npu
git clone https://github.com/luanmuc/luci-app-airoha-npu.git package/luci-app-airoha-npu || exit 1

# Lucky大吉插件
git clone --depth=1 https://github.com/gdy666/luci-app-lucky.git package/luci-app-lucky || exit 1

git clone https://github.com/pymumu/openwrt-smartdns package/smartdns
git clone https://github.com/pymumu/luci-app-smartdns package/luci-app-smartdns

# 2.拉取adguardhome luci管理界面（ThingsWhy修复版，适配ucode luci）
git clone https://github.com/ThingsWhy/luci-app-adguardhome package/luci-app-adguardhome
