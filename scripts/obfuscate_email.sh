#!/bin/bash
# Obfuscate email addresses for phishing campaigns

EMAIL="$1"

if [ -z "$EMAIL" ]; then
    echo "Usage: $0 <email-address>"
    exit 1
fi

curl -s -X POST http://localhost:8080/transform \
    -H "Content-Type: application/json" \
    -d "{\"function\":\"email_obfuscation\",\"input\":\"$EMAIL\"}" \
    | jq -r '.output'

