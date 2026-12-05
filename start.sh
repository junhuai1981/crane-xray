#!/bin/sh
PORT=${PORT:-8080}
UUID=${UUID:?UUID env var is required}
mkdir -p /tmp/nginx-client /tmp/nginx-proxy
sed -e "s/__UUID__/$UUID/" /app/config.template.json > /tmp/config.json
if [ "$PORT" = "8080" ]; then
  sed -e "s/__PORT__/$PORT/" -e "s/__EXTRA_LISTEN__//" /app/nginx.conf > /tmp/nginx.conf
else
  sed -e "s/__PORT__/$PORT/" -e "s/__EXTRA_LISTEN__/        listen 8080;/" /app/nginx.conf > /tmp/nginx.conf
fi
/usr/local/bin/xray run -c /tmp/config.json &
exec nginx -c /tmp/nginx.conf -g 'daemon off;'
