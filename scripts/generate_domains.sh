#!/bin/bash
# Generate typosquatted domains for phishing

TARGET_DOMAIN="$1"

if [ -z "$TARGET_DOMAIN" ]; then
    echo "Usage: $0 <target-domain>"
    exit 1
fi

# Call redstr HTTP API
RESULT=$(curl -s -X POST http://localhost:8080/transform \
    -H "Content-Type: application/json" \
    -d "{\"function\":\"domain_typosquat\",\"input\":\"$TARGET_DOMAIN\"}")

echo "$RESULT" | jq -r '.output'

