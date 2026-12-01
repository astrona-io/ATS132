#!/usr/bin/env bash
# Checks that the example repository is in place. Grades nothing.
set -euo pipefail
test "$(sudo -u student -H git -C /home/student/orbit rev-parse --short main)" = cf43fac
test "$(sudo -u student -H git -C /home/student/orbit rev-parse --short power)" = 02386a8
