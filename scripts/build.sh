#!/usr/bin/env bash
# Build paper PDF and an Overleaf-ready zip (Overleaf free tier: New Project -> Upload Project).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/paper"
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
mkdir -p "$ROOT/dist"
cp main.pdf "$ROOT/dist/paper.pdf"
rm -f "$ROOT/dist/overleaf-upload.zip"
# Only sources: Overleaf compiles them itself (IEEEtran is built in).
zip -q -j "$ROOT/dist/overleaf-upload.zip" main.tex refs.bib
if grep -n -i -E '\b(we (achieved|observed)|accuracy of [0-9]|saved [0-9])' main.tex; then
  echo "WARNING: possible result claim found (paper-content-integrity spec)" >&2
fi
echo "OK: dist/paper.pdf, dist/overleaf-upload.zip"
