#!/bin/bash
# scripts/uninstall.sh
set -uo pipefail

[ "$(id -u)" = 0 ] || { echo "Loi: can chay bang root (sudo)" >&2; exit 1; }

echo "Dang go xupanel..."
systemctl disable --now xupanel xupanel-helper >/dev/null 2>&1
rm -f /etc/systemd/system/xupanel.service /etc/systemd/system/xupanel-helper.service
systemctl daemon-reload
[ "$(readlink /usr/local/bin/xp)" = /usr/local/bin/xupanel ] && rm -f /usr/local/bin/xp
rm -f /usr/local/bin/xupanel /usr/local/sbin/xupanel-helper /etc/apt/apt.conf.d/99xupanel-no-auto-upgrade
sed -i '/^# xupanel: thanh vien chi thay tien trinh cua minh (hidepid)$/,+1d' /etc/fstab
grep -q hidepid /etc/fstab || mount -o remount,hidepid=0 /proc 2>/dev/null
rm -rf /var/lib/xupanel /var/lib/xupanel-acme /run/xupanel /var/log/xupanel-install.log /var/log/xupanel-job.log
id xupanel >/dev/null 2>&1 && userdel xupanel

echo "Da go xupanel."
echo "Website, du an, Nginx, user www va chung chi trong /etc/xupanel duoc giu lai de website van chay."
