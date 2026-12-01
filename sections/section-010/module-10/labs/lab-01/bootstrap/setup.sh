#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-132-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/beacon-132-010-01-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" log.md "Nova Reyes" nova@starfleet.example 2026-07-01T08:00:00+00:00 "Start the signal log" <<'FILE'
# Signal log
FILE
commit_file "$workspace" beacon.md "Kai Okafor" kai@starfleet.example 2026-07-02T09:20:00+00:00 "Add the beacon settings" <<'FILE'
# Beacon

Power: 20 W
FILE
commit_file "$workspace" log.md "Lena Park" lena@starfleet.example 2026-07-03T10:40:00+00:00 "Record the first signal" <<'FILE'
# Signal log

- 2026-07-03: weak signal from the north
FILE
commit_file "$workspace" beacon.md "Kai Okafor" kai@starfleet.example 2026-07-04T11:05:00+00:00 "Raise the beacon power" <<'FILE'
# Beacon

Power: 35 W
FILE
commit_file "$workspace" schedule.md "Nova Reyes" nova@starfleet.example 2026-07-05T12:30:00+00:00 "Add the watch schedule" <<'FILE'
# Watch schedule

- Night: Kai Okafor
FILE
commit_file "$workspace" beacon.md "Lena Park" lena@starfleet.example 2026-07-06T13:15:00+00:00 "Set the beacon interval" <<'FILE'
# Beacon

Power: 35 W
Interval: 10 s
FILE
commit_file "$workspace" log.md "Nova Reyes" nova@starfleet.example 2026-07-07T14:50:00+00:00 "Record the second signal" <<'FILE'
# Signal log

- 2026-07-03: weak signal from the north
- 2026-07-07: strong signal from the east
FILE
