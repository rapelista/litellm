#!/bin/bash

# Muat file .env dari direktori induk (karena script ini ada di dalam folder scripts/)
source "$(dirname "$0")/../.env"

# Pastikan LITELLM_MASTER_KEY tersedia
if [ -z "$LITELLM_MASTER_KEY" ]; then
    echo "Error: LITELLM_MASTER_KEY tidak ditemukan di file .env"
    exit 1
fi

curl -X POST "http://localhost:4000/v1/chat/completions" \
	-H "Authorization: Bearer $LITELLM_MASTER_KEY" \
	-H "Content-Type: application/json" \
	-d '{
		"model": "gemini-3.1-pro-preview",
		"messages": [
			{
				"role": "user",
				"content": "hi there"
			}
		]
	}'
