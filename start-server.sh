#!/bin/bash

echo "🚀 Starting IDM-64 Web Tool..."
echo ""
echo "The server will start on: http://localhost:8000"
echo "Press Ctrl+C to stop the server"
echo ""

# Try to use python3 first, then python, then node
if command -v python3 &> /dev/null; then
    echo "Using Python 3..."
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "Using Python 2..."
    python -m SimpleHTTPServer 8000
elif command -v npx &> /dev/null; then
    echo "Using Node.js..."
    npx http-server -p 8000
else
    echo "❌ Error: No web server found!"
    echo "Please install Python or Node.js"
    exit 1
fi
