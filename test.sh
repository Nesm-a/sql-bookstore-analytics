#!/usr/bin/env bash
set -e
out=$(./run.sh)
echo "$out" | grep -q "scifi  *Dune  *100.0  *1" || { echo "rank query wrong"; exit 1; }
echo "$out" | grep -q "2026-10-14" || { echo "running total missing"; exit 1; }
echo ok
