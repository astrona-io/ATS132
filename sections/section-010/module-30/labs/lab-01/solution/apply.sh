#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-132-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/station-132-010-03-01
as_student sh -c "cd '$workspace' && git grep -n seperate > typo-lines.txt"
as_student sh -c "cd '$workspace' && echo 951aada > typo-commit.txt"
as_student sh -c "cd '$workspace' && printf 'Kai Okafor\n2026-09-03\n' > typo-author.txt"
