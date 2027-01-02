#!/bin/sh -eux

REALWEATHER_URL="https://github.com/evogelsa/dcs-real-weather/releases/download/v2.6.0/realweather_linux_amd64_v2.6.0.tar.gz"
REALWEATHER_SHA256="98bb83f71cc22bbcf9b453041668439953488d89b9180ac7a470f00c915388b8"

REALWEATHER_TMP=$(mktemp -d)
trap 'rm -rf "$REALWEATHER_TMP"' EXIT

curl -fLo "$REALWEATHER_TMP/realweather.tar.gz" "$REALWEATHER_URL"
echo "$REALWEATHER_SHA256  $REALWEATHER_TMP/realweather.tar.gz" | sha256sum -c -
tar -xzf "$REALWEATHER_TMP/realweather.tar.gz" -C "$REALWEATHER_TMP" --no-same-owner realweather config.toml
[ "$(od -An -tx1 -N6 "$REALWEATHER_TMP/realweather" | tr -d ' \n')$(od -An -tx1 -j18 -N2 "$REALWEATHER_TMP/realweather" | tr -d ' \n')" = 7f454c4602013e00 ]
install -D -m 755 "$REALWEATHER_TMP/realweather" ~/bin/realweather
install -D -m 644 "$REALWEATHER_TMP/config.toml" ${WINEPREFIX:-$HOME/.wine}/drive_c/DCS_configs/DCS_defaults/RealWeather/config.toml
