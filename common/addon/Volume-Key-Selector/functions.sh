chmod -R 0755 $MODPATH/config/VK/*
keycheck="$MODPATH/config/VK/tools/keycheck"

chooseportold() {
while true; do
$keycheck
s=$?
timeout 0.3 $keycheck
p=$?
if [ "$1" == "UP" ] ; then
UP=$s
break
elif [ "$1" == "DOWN" ] ; then
DOWN=$s
break
elif [ $s -eq $UP ] ; then

[ $p -eq 124 ] && return 100 || return 0

elif [ $s -eq $DOWN ] ; then

[ $p -eq 124 ] && return 101 || return 1
fi
done
}
