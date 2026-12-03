#!/bin/sh
# Download the GeoLite2 databases that LogLynx reads, once per month

while true; do
    delay=30d
    for db in City ASN; do
        wget -nv "https://github.com/P3TERX/GeoLite.mmdb/raw/download/GeoLite2-$db.mmdb" -O "/geoip/GeoLite2-$db.mmdb.tmp" \
            && mv "/geoip/GeoLite2-$db.mmdb.tmp" "/geoip/GeoLite2-$db.mmdb" \
            || delay=1h # retry a failed download sooner
    done
    sleep "$delay"
done
