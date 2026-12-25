
#!/usr/bin/env bash

SRVPORT=4499

prerequisites() {
    for cmd in fortune cowsay socat; do
        command -v "$cmd" >/dev/null 2>&1 || {
            echo "Missing dependency: $cmd"
            exit 1
        }
    done
}

main() {
    prerequisites

    echo "Wisdom served on port=$SRVPORT..."

    exec socat \
        TCP-LISTEN:${SRVPORT},reuseaddr,fork \
         SYSTEM:"/bin/bash /app/handle_request.sh"
}

main
