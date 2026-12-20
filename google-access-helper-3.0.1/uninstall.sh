#!/bin/sh
# Stop the core and remove auto-start on Linux / macOS.
set -eu
OS=$(uname -s)
if [ "$OS" = "Darwin" ]; then
  DST="$HOME/Library/Application Support/GoogleAccessHelper"
  PLIST="$HOME/Library/LaunchAgents/com.googleaccesshelper.core.plist"
  launchctl unload "$PLIST" 2>/dev/null || true
  rm -f "$PLIST"
else
  DST="$HOME/.local/share/GoogleAccessHelper"
  systemctl --user disable --now google-access-helper.service 2>/dev/null || true
  rm -f "$HOME/.config/systemd/user/google-access-helper.service"
  rm -f "$HOME/.config/autostart/google-access-helper.desktop"
  pkill -x mihomo 2>/dev/null || true
fi
echo "Core stopped and auto-start removed."
echo "Remove the extension in chrome://extensions, then delete: $DST"
