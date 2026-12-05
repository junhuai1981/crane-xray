#!/bin/sh
PORT=${PORT:-8080}
UUID=${UUID:?UUID env var is required}
sed -e "s/__PORT__/$PORT/" -e "s/__UUID__/$UUID/" /app/config.template.json > /app/config.json
exec /usr/local/bin/xray run -c /app/config.json
