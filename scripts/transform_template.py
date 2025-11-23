#!/usr/bin/env python3
"""
Transform EvilJinx phishlet templates with redstr obfuscation
"""
import sys
import json
import requests

def transform_text(text, method):
    """Transform text using redstr API"""
    url = "http://localhost:8080/transform"
    payload = {"function": method, "input": text}
    response = requests.post(url, json=payload)
    return response.json()["output"]

def process_phishlet(phishlet_path):
    """Process phishlet file and obfuscate JavaScript"""
    with open(phishlet_path, 'r') as f:
        content = f.read()
    
    # Find and obfuscate JavaScript sections
    # This is a simplified example
    obfuscated = transform_text(content, "js_string_concat")
    
    return obfuscated

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <phishlet-file>")
        sys.exit(1)
    
    result = process_phishlet(sys.argv[1])
    print(result)

