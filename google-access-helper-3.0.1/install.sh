#!/bin/sh
# Google Access Helper foolproof installer for Linux and macOS.
# Downloads the mihomo core for this OS/arch, installs to a fixed folder,
# sets auto-start on login, starts the core, and prints the one manual
# Chrome step (Chrome forbids silent extension installation).
set -eu
SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
VER=v1.19.34
OS=$(uname -s)
ARCH=$(uname -m)
case "$OS" in
  Linux)
    DST="$HOME/.local/share/GoogleAccessHelper"
    case "$ARCH" in
      x86_64|amd64) ASSET="mihomo-linux-amd64-v1-$VER.gz" ;;
      aarch64|arm64) ASSET="mihomo-linux-arm64-$VER.gz" ;;
      *) echo "Unsupported Linux arch: $ARCH"; exit 1 ;;
    esac
    ;;
  Darwin)
    DST="$HOME/Library/Application Support/GoogleAccessHelper"
    case "$ARCH" in
      x86_64) ASSET="mihomo-darwin-amd64-v1-$VER.gz" ;;
      arm64) ASSET="mihomo-darwin-arm64-$VER.gz" ;;
      *) echo "Unsupported macOS arch: $ARCH"; exit 1 ;;
    esac
    ;;
  *) echo "Unsupported OS: $OS (Windows users run install.bat)"; exit 1 ;;
esac
echo "Installing Google Access Helper to $DST ..."
mkdir -p "$DST/core" "$DST/extension"
cp -R "$SRC/extension/." "$DST/extension/"
if [ -f "$SRC/core/config.yaml" ]; then
  cp "$SRC/core/config.yaml" "$DST/core/config.yaml"
elif [ ! -f "$DST/core/config.yaml" ]; then
  cp "$SRC/core/config.example.yaml" "$DST/core/config.yaml"
  echo "NOTE: no node config found, installed the template."
  echo "Edit $DST/core/config.yaml and fill in your own nodes, then re-run this installer."
fi
if [ -f "$SRC/core/mihomo" ]; then
  cp "$SRC/core/mihomo" "$DST/core/mihomo"
elif [ ! -x "$DST/core/mihomo" ]; then
  echo "Downloading core $ASSET ..."
  curl -fL "https://github.com/MetaCubeX/mihomo/releases/download/$VER/$ASSET" -o "$DST/core/mihomo.gz"
  gzip -dc "$DST/core/mihomo.gz" > "$DST/core/mihomo"
  rm -f "$DST/core/mihomo.gz"
fi
chmod +x "$DST/core/mihomo"
cp "$SRC/uninstall.sh" "$DST/" 2>/dev/null || true
if [ "$OS" = "Darwin" ]; then
  xattr -dr com.apple.quarantine "$DST/core/mihomo" 2>/dev/null || true
  PLIST="$HOME/Library/LaunchAgents/com.googleaccesshelper.core.plist"
  mkdir -p "$HOME/Library/LaunchAgents"
  cat > "$PLIST" <<PLISTEOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>com.googleaccesshelper.core</string>
<key>ProgramArguments</key><array>
<string>$DST/core/mihomo</string><string>-d</string><string>$DST/core</string>
<string>-f</string><string>$DST/core/config.yaml</string></array>
<key>RunAtLoad</key><true/><key>KeepAlive</key><true/>
</dict></plist>
PLISTEOF
  launchctl unload "$PLIST" 2>/dev/null || true
  launchctl load "$PLIST"
else
  if command -v systemctl >/dev/null 2>&1 && systemctl --user show-environment >/dev/null 2>&1; then
    mkdir -p "$HOME/.config/systemd/user"
    cat > "$HOME/.config/systemd/user/google-access-helper.service" <<UNITEOF
[Unit]
Description=Google Access Helper core
After=network.target
[Service]
ExecStart=$DST/core/mihomo -d $DST/core -f $DST/core/config.yaml
Restart=on-failure
[Install]
WantedBy=default.target
UNITEOF
    systemctl --user daemon-reload
    systemctl --user enable --now google-access-helper.service
  else
    mkdir -p "$HOME/.config/autostart"
    cat > "$HOME/.config/autostart/google-access-helper.desktop" <<DESKEOF
[Desktop Entry]
Type=Application
Name=Google Access Helper core
Exec=$DST/core/mihomo -d $DST/core -f $DST/core/config.yaml
X-GNOME-Autostart-enabled=true
DESKEOF
    pkill -x mihomo 2>/dev/null || true
    nohup "$DST/core/mihomo" -d "$DST/core" -f "$DST/core/config.yaml" >/dev/null 2>&1 &
  fi
fi
sleep 2
echo -n "Core version: "
curl -sS -m 5 http://127.0.0.1:9090/version || echo "not running yet (check your node config)"
echo
echo "Core auto-starts on every login. One last manual step in Chrome:"
echo "1. Open chrome://extensions and turn on Developer mode (top right)"
echo "2. Click \"Load unpacked\" and select: $DST/extension"
echo "After that, just open Google."
if [ "$OS" = "Darwin" ]; then
  open -a "Google Chrome" "chrome://extensions" 2>/dev/null || true
  open "$DST" 2>/dev/null || true
else
  xdg-open "chrome://extensions" >/dev/null 2>&1 || true
fi
