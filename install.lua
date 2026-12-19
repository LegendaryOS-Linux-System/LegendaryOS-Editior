#!/usr/bin/env bash
# Instaluje edytor lokalnie: ~/.local/bin/legendaryedit + wpis w menu aplikacji.
set -euo pipefail
cd "$(dirname "$0")"
[[ -x bin/legendaryedit ]] || ./build.sh
mkdir -p ~/.local/bin ~/.local/share/applications ~/.local/share/icons/hicolor/scalable/apps
install -m755 bin/legendaryedit ~/.local/bin/legendaryedit
install -m644 docs/icon.svg ~/.local/share/icons/hicolor/scalable/apps/legendaryedit.svg
sed "s#@BIN@#$HOME/.local/bin/legendaryedit#" legendaryedit.desktop > ~/.local/share/applications/legendaryedit.desktop
echo "Zainstalowano. Uruchom: legendaryedit [plik|katalog]"
