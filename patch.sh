#debug dump
exec 2>/sdcard/debug.txt
set -x

#define variables
LIBAUDIOHAL=/system/lib64/libaudiohal@aidl.so
LD_LIBRARY_PATH=.
AMLCHECK=$(cat $LIBAUDIOHAL | grep -c aml.so)

if [ "$AMLCHECK" == "0" ]; then
PATCH=true
else
PATCH=false
fi

#allow patchelf to be executed
chmod 0755 $MODPATH/patchelf

cp $MODPATH/aml_map.txt ./aml_map.txt

#patching 
for LIB in ${LIBAUDIOHAL}; do
	mkdir -p $(echo $(dirname $MODPATH$LIB))
	cp $LIB $MODPATH$LIB
	if [ $PATCH == 'true' ]; then
		$MODPATH/patchelf --add-needed aml.so $MODPATH$LIB
		$MODPATH/patchelf --clear-symbol-version AServiceManager_waitForService $MODPATH$LIB
		$MODPATH/patchelf --rename-dynamic-symbols aml_map.txt $MODPATH$LIB
	fi
done

#setting permissions
ui_print " "
ui_print "  -- Setting Permissions --  "
set_perm_recursive $MODPATH 0 0 0755 0644
for i in /system/vendor /vendor /vendor/etc/vintf/manifest /system/vendor/app /vendor/app /system/vendor/etc /vendor/etc /system/odm/etc /odm/etc /system/vendor/odm/etc /vendor/odm/etc /system/vendor/overlay /vendor/overlay; do
  if [ -d "$MODPATH$i" ] && [ ! -L "$MODPATH$i" ]; then
    case $i in
      *"/vendor") set_perm_recursive $MODPATH$i 0 0 0755 0644 u:object_r:vendor_file:s0;;
      *"/app") set_perm_recursive $MODPATH$i 0 0 0755 0644 u:object_r:vendor_app_file:s0;;
      *"/overlay") set_perm_recursive $MODPATH$i 0 0 0755 0644 u:object_r:vendor_overlay_file:s0;;
      *"/etc") set_perm_recursive $MODPATH$i 0 0 0755 0644 u:object_r:vendor_configs_file:s0;;
    esac
  fi
done
ui_print " "
ui_print "  -- cleaning... --  "
if [ ! -z $MODPATH ];then
rm $MODPATH/aml_map.txt $MODPATH/patchelf $MODPATH/patch.sh
fi