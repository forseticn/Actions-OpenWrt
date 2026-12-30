# 设置默认IP地址
sed -i 's/192.168.1.1/10.0.0.3/g' package/base-files/files/bin/config_generate

# 清除登陆密码
sed -i 's/$1$V4UetPzk$CYXluq4wUazHjmCDBCqXF.//g' package/lean/default-settings/files/zzz-default-settings

# 将 Docker 菜单移动到 LuCI 服务菜单
find package feeds -type f -path '*/luci-app-dockerman/root/usr/share/luci/menu.d/*.json' \
    -exec sed -i 's|"admin/docker"|"admin/services/dockerman"|g' {} + 2>/dev/null
