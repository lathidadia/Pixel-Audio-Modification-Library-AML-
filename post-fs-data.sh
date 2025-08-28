#!/system/bin/sh
MODPATH=${0%/*}
exec 2>$MODPATH/post.txt
set -x

# Define variables
LD_LIBRARY_PATH=.
AML=/data/adb/modules/aml
MODSAML=$(find /data/adb/modules -not -path "/data/adb/modules/sv_apixaml/*" -type f \( -name aml.sh -o -name .aml.sh \))

# Source .aml.sh if exists
[ -f "$MODPATH/.aml.sh" ] && . "$MODPATH/.aml.sh"

# Copying libs
if [ -f "$MODPATH/system/lib64/aml.so" ]; then
    cp "$MODPATH/system/lib64/aml.so" "$LD_LIBRARY_PATH/aml.so" &
fi

# Source found scripts
if [ ! -z "$MODSAML" ]; then
    for MODS in $MODSAML; do
        [ -f "$MODS" ] && . "$MODS"
    done &
fi
# Patch v4a if exist
V4A=$(find /data/adb/modules -type d -name "ViPER4Android-RE")
if [ ! -z "$V4A" ];then
. $MODPATH/v4a.sh
fi