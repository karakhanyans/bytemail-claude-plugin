#!/bin/sh
# Start Bytemail's local MCP server. Claude Directory requires a bundled
# wrapper under the plugin root instead of launching the app binary directly.

BYTEMAIL_BIN="/Applications/ByteMail.app/Contents/MacOS/ByteMail"

if [ ! -e "$BYTEMAIL_BIN" ]; then
  echo "Bytemail is not installed. Expected an executable at ${BYTEMAIL_BIN}." >&2
  exit 1
fi

if [ ! -x "$BYTEMAIL_BIN" ]; then
  echo "Bytemail was found at ${BYTEMAIL_BIN}, but that file is not executable." >&2
  exit 1
fi

exec /Applications/ByteMail.app/Contents/MacOS/ByteMail --mcp "$@"
