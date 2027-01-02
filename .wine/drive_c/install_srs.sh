#!/bin/sh -eux

# SRS download link (most recent release known to work)
SRS_URL="https://github.com/ciribob/DCS-SimpleRadioStandalone/releases/download/2.3.6.0/SRS-Server-Commandline-Linux"
SRS_SHA256="a55adc6b556bce7727f480d1e59eda4c830a63530c1af1e54379afdc16d6be63"

# extract version string from $SRS_URL
SRS_DLVER=${SRS_URL%/*}
SRS_DLVER=${SRS_DLVER##*/}

# install or update SRS server
SRS_DIR=${WINEPREFIX:-$HOME/.wine}/drive_c/SRS_server
SRS_VER=$(cat $SRS_DIR/version.txt 2>/dev/null || true)
if [ "$SRS_VER" != "$SRS_DLVER" ] ; then
	mkdir -p "$SRS_DIR"
	rm -f "$SRS_DIR/SRS-Server-Commandline"
	curl -fLo "$SRS_DIR/SRS-Server-Commandline" "$SRS_URL"
	echo "$SRS_SHA256  $SRS_DIR/SRS-Server-Commandline" | sha256sum -c -
	[ "$(od -An -tx1 -N6 "$SRS_DIR/SRS-Server-Commandline" | tr -d ' \n')$(od -An -tx1 -j18 -N2 "$SRS_DIR/SRS-Server-Commandline" | tr -d ' \n')" = 7f454c4602013e00 ]
	chmod +x "$SRS_DIR/SRS-Server-Commandline"
	echo $SRS_DLVER >$SRS_DIR/version.txt
fi
