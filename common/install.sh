unzip -o "$ZIPFILE" 'system/*' -d $MODPATH >&2
unzip -o "$ZIPFILE" 'mode/*' -d $TMPDIR >&2
unzip -o "$ZIPFILE" 'META-INF/*' -d $TMPDIR >&2
mkdir -p $MODPATH/system/bin
mkdir -p $MODPATH/system/etc/sysconfig
mkdir -p $MODPATH/config/VK

cp -af $MODPATH/common/addon/Volume-Key-Selector/* $MODPATH/config/VK

#INSTALL VOLUME-KEY-SELECTOR

MODDIR=/data/adb/modules/$MODID
[ -f $MODDIR/config/VK/VKCONFIG ] && . $MODDIR/config/VK/VKCONFIG
. $MODPATH/config/VK/functions.sh
[ "$UP" == "$DOWN" ] && . $MODPATH/config/VK/inst.sh
echo "UP='$UP'
DOWN='$DOWN'
VKSEL='$VKSEL'" > $MODPATH/config/VK/VKCONFIG

source $TMPDIR/META-INF/extra/test

mkdir $MODPATH/config/install
CONFIG=""
confp=$MODDIR/config/install/inst
[ -f $confp ] && [ -n "`cat $confp`" ] && if true; then
echo "
=====================================================
- Old configuration detected, do you want to apply? -
=====================================================

(Vol + Yes) × (Vol - No)
"

$VKSEL && CONFIG="`cat $confp`"
fi
printmen() {
i=1
ui_print "
(Volume + next) × (Volume - Select)
"
IFS=:
for a in $OP; do
ui_print "$i. $a"
i=$((i+1))
sleep 0.2
done
unset IFS
}

setAL() {
AL=1
nam="$1"
tam="$2"
L="`echo "$CONFIG" | egrep -o "$nam=[0-9]+"`"
if [[ "$L" ]] ; then

AL=`echo $L | cut -d'=' -f2`
else
printmen
while true; do
ui_print "   $AL"
	if $VKSEL; then
		AL=$((AL + 1))
	else 
		break
	fi
	if [ $AL -gt $tam ]; then
		AL=1
	fi
done
CONFIG="$CONFIG""$nam=$AL
"

fi
}

# check compatibility
source $TMPDIR/META-INF/extra/compatibility
PRF=/data/adb/modules_update/OpTX/config/processor

if [ "$(cat $PRF)" == "exynos" ]; then

cp -af $TMPDIR/mode/1/system $MODPATH/
source $TMPDIR/META-INF/extra/1
source $TMPDIR/META-INF/extra/2
source $TMPDIR/META-INF/extra/exynos

    fi

if [ "$(cat $PRF)" == "snapdragon" ]; then

cp -af $TMPDIR/mode/2/system $MODPATH/
source $TMPDIR/META-INF/extra/3
source $TMPDIR/META-INF/extra/qcom

    fi

if [ "$(cat $PRF)" == "mediatek" ]; then

cp -af $TMPDIR/mode/3/system $MODPATH/
source $TMPDIR/META-INF/extra/3
source $TMPDIR/META-INF/extra/mtk

    fi

if [ "$(getprop ro.system.build.version.sdk)" == "30" ]; then

source $TMPDIR/META-INF/extra/4

    fi

source $TMPDIR/META-INF/extra/generic

source $TMPDIR/META-INF/extra/volt

source $TMPDIR/META-INF/extra/SQLite

source $TMPDIR/META-INF/extra/gms

source $TMPDIR/META-INF/extra/Analytics_Remover

source $TMPDIR/META-INF/extra/zswap

pre="#!/system/bin/sh
MODPATH=$MODDIR"
optx=`cat $MODPATH/system/bin/help`
echo "$pre
$optx" > $MODPATH/system/bin/help

sleep 0.2

[[ "$CONFIG" ]] && echo "$CONFIG" > $MODPATH/config/install/inst

cp -af $MODPATH/mode/game_booster $MODPATH/config
cp -f $MODPATH/config/game_booster/game_booster $MODPATH/system/bin/