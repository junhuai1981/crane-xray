FROM alpine:latest
RUN apk add --no-cache ca-certificates curl unzip nginx \
 && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip \
 && unzip /tmp/xray.zip -d /usr/local/bin/ \
 && chmod +x /usr/local/bin/xray \
 && mkdir -p /run/nginx /var/log/nginx /var/lib/nginx/tmp
COPY config.template.json start.sh nginx.conf /app/
WORKDIR /app
CMD ["sh", "start.sh"]
