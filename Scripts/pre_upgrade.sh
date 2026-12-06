#!/bin/sh

prepare_sn_upgrade() {
	UPGRADELOG=/tmp/sn-upgrade.log
	echo "Prepare SN LSP for upgrade to version $1" > $UPGRADELOG
	/opt/secretnet/sbin/snunblock 1>>$UPGRADELOG 2>&1
	# Сохранение конфигурации
	/opt/secretnet/bin/snbckctl --backup=users,snsettings 1>>$UPGRADELOG 2>&1
	mkdir -p /opt/secretnet-archive/usr/backup 1>>$UPGRADELOG 2>&1
	cp -Rf /opt/secretnet/usr/backup/* /opt/secretnet-archive/usr/backup 1>>$UPGRADELOG 2>&1
}

SN_VERSION=1.7-471
prepare_sn_upgrade "$SN_VERSION"
