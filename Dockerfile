FROM alpine:latest
ARG TARGETARCH
RUN apk add --no-cache ca-certificates curl unzip nginx \
 && if [ "$TARGETARCH" = "arm64" ]; then XRAY_FILE=Xray-linux-arm64-v8a.zip; else XRAY_FILE=Xray-linux-64.zip; fi \
 && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/${XRAY_FILE} \
 && unzip /tmp/xray.zip -d /usr/local/bin/ \
 && chmod +x /usr/local/bin/xray \
 && mkdir -p /run/nginx /var/log/nginx /var/lib/nginx/tmp
COPY config.template.json start.sh nginx.conf /app/
WORKDIR /app
CMD ["sh", "start.sh"]
