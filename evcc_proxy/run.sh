#!/usr/bin/with-contenv bashio

EVCC_IP=$(bashio::config 'evcc_ip')
EVCC_PORT=$(bashio::config 'evcc_port')
EVCC_URL="http://${EVCC_IP}:${EVCC_PORT}"

bashio::log.info "Starting evcc Proxy..."
bashio::log.info "evcc URL: ${EVCC_URL}"

cat > /etc/nginx/http.d/evcc_proxy.conf << NGINX
server {
    listen 8099;

    location / {
        proxy_pass ${EVCC_URL}/;
        # evcc checks the websocket Origin against Host; behind HA ingress they differ (403 -> "not connected to a server").
        proxy_set_header Host ${EVCC_IP}:${EVCC_PORT};
        proxy_set_header Origin ${EVCC_URL};
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;

        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";

        proxy_read_timeout 86400;
    }
}
NGINX

bashio::log.info "nginx config written, starting nginx..."
nginx -g "daemon off;"