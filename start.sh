#!/bin/bash

# Create necessary directories
mkdir -p downloads temp

# Install ffmpeg if not present
if ! command -v ffmpeg &> /dev/null; then
    echo "Installing ffmpeg..."
    apt-get update && apt-get install -y ffmpeg
fi

# Run the bot
python bot.py