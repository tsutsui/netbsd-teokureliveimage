#! /bin/sh

if [ -f REVISION ]; then
	. ./REVISION
fi
if [ "${REVISION}"X = "X" ]; then
	REVISION=$(date +%C%y%m%d)
fi

echo rsync images/${REVISION}
(cd images && rsync -av ${REVISION} teokurebsd.org:/var/www/html/netbsd/liveimage)
