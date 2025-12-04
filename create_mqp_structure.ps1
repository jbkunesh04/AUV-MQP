# Run from inside the mqp-auv folder
$dirs = @(
  "sensors\hardware",
  "sensors\data-sheets",
  "sensors\firmware",
  "sensors\examples",
  "team-notes\members\julia",
  "team-notes\members\emily",
  "team-notes\members\chris",
  "team-notes\members\nick"
)
foreach ($d in $dirs) {
  New-Item -ItemType Directory -Path $d -Force | Out-Null
}

@sensorsReadme = @'
# Sensors — Overview

This folder contains documentation, hardware references, firmware, and examples for the sensors used by the project.

Structure
- hardware/: mechanical and electrical drawings, BOMs
- data-sheets/: PDF or links to sensor datasheets
- firmware/: sensor firmware and drivers
- examples/: short example scripts demonstrating sensor usage

How to use
- Add datasheets to data-sheets/
- Put firmware in firmware/ and include build instructions
- Keep short runnable examples in examples/

Notes
- Tag important files with metadata in their filenames, e.g., `accl_bma280_v1_datasheet.pdf`
- Use this README to list supported sensors and their status (prototype / production / deprecated)
'@
Set-Content -Path "sensors\README.md" -Value $sensorsReadme -NoNewline

"# placeholder to ensure the directory is committed" | Set-Content -Path "sensors\hardware\.gitkeep"
"# placeholder to ensure the directory is committed" | Set-Content -Path "sensors\data-sheets\.gitkeep"
"# placeholder to ensure the directory is committed" | Set-Content -Path "sensors\firmware\.gitkeep"
"# placeholder to ensure the directory is committed" | Set-Content -Path "sensors\examples\.gitkeep"

@teamNotes = @'
# Team Notes

This folder stores individual team member notes, meeting notes, and personal TODOs. Keep personal or private notes in your member folder; use meeting-notes.md for shared meeting minutes.

Structure
- members/<username>/README.md — personal overview & contact
- members/<username>/meeting-notes.md — meeting minutes relevant to the user
- members/<username>/tasks.md — user tasks and TODOs

Guidelines
- Start each meeting note with date and short summary.
- Use tasks.md for current work and backlog.
- Respect privacy: mark any private notes clearly or keep them outside the repo if required.
'@
Set-Content -Path "team-notes\README.md" -Value $teamNotes -NoNewline

$members = @("julia","emily","chris","nick")
foreach ($m in $members) {
  $nameCap = ($m.Substring(0,1).ToUpper() + $m.Substring(1))
  Set-Content -Path "team-notes\members\$m\README.md" -Value "# $nameCap`n`nRole: `nContact: `n`nCurrent focus`n- `n`nAreas of ownership`n- `n`nQuick links`n- Link to tickets, docs, or repos"
  Set-Content -Path "team-notes\members\$m\meeting-notes.md" -Value "# Meeting Notes — $nameCap`n`nYYYY-MM-DD — summary`n- decisions:`n- action items:"
  Set-Content -Path "team-notes\members\$m\tasks.md" -Value "# Tasks — $nameCap`n`n- [ ] Task 1 — due YYYY-MM-DD`n- [ ] Task 2"
}

Write-Output "Created sensors/ and team-notes/ structure with member templates."
