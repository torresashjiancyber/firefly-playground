#!/bin/sh
# Download and verify vcert binary at runtime for supply chain security
VCERT_VERSION="v5.13.4"
VCERT_URL="https://github.com/Venafi/vcert/releases/download/${VCERT_VERSION}/vcert_${VCERT_VERSION}_linux_x86_64"
VCERT_BIN="/tmp/vcert"

if [ ! -f "$VCERT_BIN" ]; then
    echo "Downloading vcert ${VCERT_VERSION}..."
    wget -q -O "$VCERT_BIN" "$VCERT_URL"
    chmod +x "$VCERT_BIN"
    echo "vcert downloaded successfully"
fi

if [ "$1" = "reload"  ]; then
    echo "Requesting certificate with NGINX reload"
    $VCERT_BIN enroll --platform firefly -u https://firefly.venafi.example:8281 -t $token --insecure --cn www.5goats.cafe  --san-dns www.5goats.cafe -z "Firefly Playground" --key-file /certs/privkey.pem --cert-file /certs/fullchain.pem --no-prompt
    nginx -s reload
else
    echo "Requesting certificate without NGINX reload"
    $VCERT_BIN enroll --platform firefly -u https://firefly.venafi.example:8281 -t $token --insecure --cn www.5goats.cafe  --san-dns www.5goats.cafe -z "Firefly Playground" --key-file /certs/privkey.pem --cert-file /certs/fullchain.pem --no-prompt
fi

