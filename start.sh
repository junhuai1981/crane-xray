#!/bin/sh
PORT=${PORT:-8080}
UUID=${UUID:?UUID env var is required}
sed -e "s/__UUID__/$UUID/" /app/config.template.json > /app/config.json
sed -e "s/__PORT__/$PORT/" /app/nginx.conf > /etc/nginx/nginx.conf
/usr/local/bin/xray run -c /app/config.json &
exec nginx -g 'daemon off;'
