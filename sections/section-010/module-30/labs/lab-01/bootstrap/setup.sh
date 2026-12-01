#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-132-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/station-132-010-03-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" README.md "Nova Reyes" nova@starfleet.example 2026-09-01T08:00:00+00:00 "Add the station README" <<'FILE'
# Station manual

The procedures of the Station research module.
FILE
commit_file "$workspace" hatch.md "Nova Reyes" nova@starfleet.example 2026-09-02T09:00:00+00:00 "Add the hatch procedure" <<'FILE'
# Hatch procedure

1. Check the pressure on both sides.
2. Open the inner hatch.
FILE
commit_file "$workspace" hatch.md "Kai Okafor" kai@starfleet.example 2026-09-03T10:30:00+00:00 "Add the hatch checks" <<'FILE'
# Hatch procedure

1. Check the pressure on both sides.
2. Open the inner hatch.
3. Close the seperate seal and wait 3 minutes.
4. Open the outer hatch.
FILE
commit_file "$workspace" storage.md "Lena Park" lena@starfleet.example 2026-09-04T11:45:00+00:00 "Add the storage rules" <<'FILE'
# Storage

Keep food and tools in separate lockers.
FILE
commit_file "$workspace" hatch.md "Lena Park" lena@starfleet.example 2026-09-05T13:15:00+00:00 "Shorten the seal wait" <<'FILE'
# Hatch procedure

1. Check the pressure on both sides.
2. Open the inner hatch.
3. Close the seperate seal and wait 2 minutes.
4. Open the outer hatch.
FILE
commit_file "$workspace" README.md "Nova Reyes" nova@starfleet.example 2026-09-06T14:20:00+00:00 "Link the procedures" <<'FILE'
# Station manual

The procedures of the Station research module.
See hatch.md and storage.md.
FILE
