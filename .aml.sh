#!/system/bin/sh
MODDIR=${0%/*}
MODPATH=$MODDIR

CFGFILE=/vendor/etc/audio_effects_config.xml
MODCFGFILE="$MODPATH/system/vendor/etc/audio_effects_config.xml"
if [ ! -f $CFGFILE ]; then

    mkdir -p $(dirname $MODCFGFILE)
    
    chmod 0755 $(dirname $MODCFGFILE)
    chown root:shell $(dirname $MODCFGFILE)
    
    cat << EOF > $MODCFGFILE
<?xml version="1.0" encoding="UTF-8"?>
<audio_effects_conf version="2.0" xmlns="http://schemas.android.com/audio/audio_effects_conf/v2_0">
    <libraries>
    </libraries>
    <effects>
    </effects>
</audio_effects_conf>
EOF
    
    chmod 0644 $MODCFGFILE
    chown root:root $MODCFGFILE
    
    chcon u:object_r:vendor_configs_file:s0 $MODCFGFILE
fi