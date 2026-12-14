#!/bin/sh
set -eu
cd "$(dirname "$0")"
sh core/show-os.sh
make -C core test
core/campusbook --students 6
if command -v valgrind >/dev/null; then
 valgrind --error-exitcode=2 --leak-check=full core/campusbook --check < core/samples.txt
 valgrind --error-exitcode=2 --leak-check=full core/campusbook --students 4
fi
