#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-132-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/beacon-132-010-01-01
as_student sh -c "cd '$workspace' && git log --oneline -- beacon.md > beacon-history.txt"
as_student sh -c "cd '$workspace' && git log --oneline -- beacon.md | tail -n 1 | cut -d ' ' -f 1 > added.txt"
as_student sh -c "cd '$workspace' && git shortlog -sn HEAD > authors.txt"
