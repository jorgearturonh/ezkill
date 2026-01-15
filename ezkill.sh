#!/bin/bash

# ezkill - Easily kill all processes running on a specific port
# Usage: ezkill <port>

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if port argument is provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: Port number is required${NC}"
    echo "Usage: ezkill <port>"
    echo "Example: ezkill 3000"
    exit 1
fi

PORT=$1

# Validate port is a number
if ! [[ "$PORT" =~ ^[0-9]+$ ]]; then
    echo -e "${RED}Error: Port must be a number${NC}"
    exit 1
fi

# Check if port is in valid range
if [ "$PORT" -lt 1 ] || [ "$PORT" -gt 65535 ]; then
    echo -e "${RED}Error: Port must be between 1 and 65535${NC}"
    exit 1
fi

# Find processes using the port
# Use || true to prevent set -e from exiting when no processes are found
PIDS=$(lsof -ti:$PORT 2>/dev/null || true)

if [ -z "$PIDS" ]; then
    echo -e "${YELLOW}No processes found running on port $PORT${NC}"
    exit 0
fi

# Display processes that will be killed
echo -e "${YELLOW}Found processes on port $PORT:${NC}"
lsof -i:$PORT 2>/dev/null | tail -n +2 || true

# Kill the processes
echo -e "${GREEN}Killing processes...${NC}"
for PID in $PIDS; do
    if kill -9 $PID 2>/dev/null; then
        echo -e "${GREEN}✓ Killed process $PID${NC}"
    else
        echo -e "${RED}✗ Failed to kill process $PID${NC}"
    fi
done

echo -e "${GREEN}Done! Port $PORT is now free.${NC}"
