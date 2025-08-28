libdir="/vendor"

LIB=libv4a_re.so
LIBNAME=v4a_re
NAME=v4a_re
UUID=90380da3-8536-4744-a6a3-5731970e640f
TYPE=b9bc100c-26cd-42e6-acb6-cad8c3f778de
AUDEFXML="$(find $MODPATH -type f -name *audio*effects*.xml)"

for XML in $AUDEFXML; do
	sed -i "/<libraries>/a\        <library name=\"$LIBNAME\" path=\"$LIB\"\/>" $XML
	sed -i "/<effects>/a\        <effect name=\"$NAME\" library=\"$LIBNAME\" uuid=\"$UUID\"\ type=\"$TYPE\"\/>" $XML
done