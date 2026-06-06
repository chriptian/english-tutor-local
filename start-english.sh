#!/bin/bash

# Usage: ./start-english.sh [mode] [topic]
# Modes: casual, technical, business, challenge, interview
# Example: ./start-english.sh technical "explaining APIs to a client"

MODE=${1:-casual}
TOPIC=${2:-"your day"}
DATE=$(date "+%Y-%m-%d %H:%M")

echo ""
echo "=================================="
echo "  English Session — $DATE"
echo "  Mode: $MODE"
echo "  Topic: $TOPIC"
echo "=================================="
echo ""

PROMPT="[Session start] Mode: [$MODE]. Today's topic: $TOPIC. Please greet me and start the session."

ollama run english-tutor "$PROMPT"
