#!/system/bin/sh
MODPATH=${0%/*}

#mounting every file in system
AUD=$(find $MODPATH/system -type f)
if [ ! -z "$AUD" ];then
for i in $AUD; do
  j="$(echo $i | sed "s|$MODPATH||")"
  mount -o bind $i $j
done

#change permissions of service to allow it to execute
chmod 0755 $MODPATH/system/vendor/bin/hw/vendor.aml.effect-service

#restarting audioserver
killall -q audioserver
sleep 5
fi

#restarting service
while sleep 2; do
    if ! ps -e | grep -q "[v]endor.aml.effect-service"; then
        /vendor/bin/hw/vendor.aml.effect-service
    fi
done &