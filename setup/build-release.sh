#!/bin/sh
# Builds the two download zips attached to each GitHub release.
# Run from the repo root:  sh setup/build-release.sh
# Output lands in dist/ (ignored by git).
set -e

rm -rf dist && mkdir -p dist/claude/strokes-gained-round dist/chatgpt/strokes-gained-chatgpt/files-to-upload

# Claude (and ChatGPT workspace Skills): the skill folder at the top of the zip.
cp -R SKILL.md AGENTS.md scripts references examples dist/claude/strokes-gained-round/
(cd dist/claude && zip -qr ../strokes-gained-round.zip strokes-gained-round -x '*.DS_Store')

# ChatGPT Project: the four files flat, plus the text to paste.
cp setup/chatgpt-project-instructions.txt dist/chatgpt/strokes-gained-chatgpt/paste-into-instructions.txt
cp SKILL.md scripts/calculate_strokes_gained.py references/pga-tour-baselines.csv references/methodology.md \
  dist/chatgpt/strokes-gained-chatgpt/files-to-upload/
(cd dist/chatgpt && zip -qr ../strokes-gained-chatgpt.zip strokes-gained-chatgpt -x '*.DS_Store')

rm -rf dist/claude dist/chatgpt
ls -l dist
