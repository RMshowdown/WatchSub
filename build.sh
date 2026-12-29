#!/usr/bin/env bash
# Builds dist/WatchSub.exe. Needs Blood 0.0.26 (`blood` on the PATH), nothing else.
set -e
cd "$(dirname "$0")"
mkdir -p dist
blood build watchsub.main -o dist/WatchSub.exe
rm -f dist/WatchSub.pdb
