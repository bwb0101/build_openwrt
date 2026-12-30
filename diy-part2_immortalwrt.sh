#!/bin/bash

# Modify default IP
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate

# replace ash to bash
sed -i 's/\/bin\/ash/\/bin\/bash/' package/base-files/files/etc/passwd

# replace default banner
rm -rf package/base-files/files/etc/banner
cp $GITHUB_WORKSPACE/data/banner package/base-files/files/etc/banner

# 将 feeds/packages/lang/rust 替换为 master 分支的最新版（修复 ci-llvm(1.96.0) 404）
# git clone --depth=1 --filter=blob:none --no-checkout https://github.com/immortalwrt/packages.git /tmp/imm-pkg
# git -C /tmp/imm-pkg sparse-checkout set lang/rust
# git -C /tmp/imm-pkg checkout
# rm -rf feeds/packages/lang/rust
# cp -r /tmp/imm-pkg/lang/rust feeds/packages/lang/rust
# rm -rf /tmp/imm-pkg
