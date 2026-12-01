#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-132-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/relay-132-010-02-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" relay.md "Nova Reyes" nova@starfleet.example 2026-08-01T08:00:00+00:00 "Add the relay plan" <<'FILE'
# Relay plan

Channel: 7
FILE
commit_file "$workspace" antenna.md "Kai Okafor" kai@starfleet.example 2026-08-02T09:10:00+00:00 "Add the antenna settings" <<'FILE'
# Antenna

Direction: south
Power: 40 W
FILE
commit_file "$workspace" antenna.md "Lena Park" lena@starfleet.example 2026-08-03T10:20:00+00:00 "Point the antenna north" <<'FILE'
# Antenna

Direction: north
Power: 40 W
FILE
student_git "$workspace" tag v1.0
commit_file "$workspace" schedule.md "Kai Okafor" kai@starfleet.example 2026-08-04T11:30:00+00:00 "Add the relay schedule" <<'FILE'
# Relay schedule

- 06:00 to 18:00: relay on
- 18:00 to 06:00: relay off
FILE
student_git "$workspace" branch calibrate
commit_file "$workspace" antenna.md "Nova Reyes" nova@starfleet.example 2026-08-05T12:40:00+00:00 "Lower the antenna power" <<'FILE'
# Antenna

Direction: north
Power: 25 W
FILE
commit_file "$workspace" relay.md "Lena Park" lena@starfleet.example 2026-08-06T13:50:00+00:00 "Fix the relay channel" <<'FILE'
# Relay plan

Channel: 9
FILE
student_git "$workspace" switch --quiet calibrate
commit_file "$workspace" calibration.md "Kai Okafor" kai@starfleet.example 2026-08-05T15:00:00+00:00 "Add the calibration notes" <<'FILE'
# Calibration

- Antenna gain: 12 dB
- Noise floor: -110 dBm
FILE
student_git "$workspace" switch --quiet main
