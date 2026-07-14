#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$1" == "list" ]; then
python3 "$SCRIPT_DIR/service_cli.py" list
elif [ "$1" == "status" ]; then
python3 "$SCRIPT_DIR/service_cli.py"  status "$2"
elif [ "$1" == "start" ]; then
python3 "$SCRIPT_DIR/service_cli.py" start "$2"
elif [ "$1" == "stop" ]; then
python3 "$SCRIPT_DIR/service_cli.py" stop "$2"
elif [ "$1" == "test" ]; then
(
        cd "$SCRIPT_DIR" || exit 1
        python3 -m pytest
    )
else
    echo "Usage: ./run.sh {list|status|start|stop|test} [service]"
fi
