#!/usr/bin/env bash
# Quick check that the Sound Here Campaign Guide answers: initialize, then list its tools.
URL="https://soundhere.com/.well-known/mcp/campaign-guide"
H=(-H "Content-Type: application/json" -H "Accept: application/json, text/event-stream")
curl -s "${H[@]}" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl-check","version":"1.0"}}}' "$URL"; echo
curl -s "${H[@]}" -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' "$URL"; echo
curl -s "${H[@]}" -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"ask_sound_here","arguments":{"question":"How much notice do you need to staff an event?"}}}' "$URL"; echo
