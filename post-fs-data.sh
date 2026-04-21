[ ! -f $MODPATH/zswap/optx ] && cp -af $MODPATH/system/bin/optx/optx $MODPATH/config/zswap/

if [ -d /sys/block/vnswap0 ]; then
sed 's/.*zram/true/g' $MODPATH/service.sh -i
cp -af $MODPATH/config/zswap/optx $MODPATH/system/bin/optx/
$MODPATH/config/zswap/swap.sh
rm -f $MODPATH/system/bin/optxkey/zram 2>/dev/null
else
sed 's/^true$/\/system\/bin\/optxkey\/zram/' $MODPATH/service.sh -i
cp -af $MODPATH/config/zswap/zram/* $MODPATH/
fi
