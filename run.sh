#!/usr/bin/env bash
set -e
db=$(mktemp)
sqlite3 "$db" < schema.sql
sqlite3 -header -column "$db" < queries.sql
rm -f "$db"
