#!/usr/bin/env bash
# Установка скилла office-docs (S.T.)
set -e
DIR="${1:-$HOME/.claude/skills/office-docs}"
mkdir -p "$DIR"
cp -R "$(dirname "$0")/skills/office-docs/." "$DIR/"
chmod +x "$DIR/scripts/"*.py 2>/dev/null || true
echo "Установлено в $DIR"
python3 "$DIR/scripts/office_docs.py" --demo >/dev/null 2>&1 && echo "Проверка пройдена" || true
