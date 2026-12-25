
#!/usr/bin/env bash

# Read the HTTP request line
IFS= read -r request || exit 0

# Read and discard the remaining HTTP headers
while IFS= read -r header; do
    [[ -z "$header" || "$header" == $'\r' ]] && break
done

# Generate a random fortune and cow
mod=$(fortune)
cow=$(cowsay "$mod")

# Escape HTML characters
body=$(printf '%s\n' "$cow" |
    sed 's/\&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')

html="<html><body><pre>${body}</pre></body></html>"
content_length=$(printf '%s' "$html" | wc -c)

# Return a complete HTTP response
printf 'HTTP/1.1 200 OK\r\n'
printf 'Content-Type: text/html; charset=utf-8\r\n'
printf 'Content-Length: %s\r\n' "$content_length"
printf 'Connection: close\r\n'
printf '\r\n'
printf '%s' "$html"
