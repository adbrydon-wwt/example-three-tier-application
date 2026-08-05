## Problem
The root README.md does not record that Forge has edited this repository, making it impossible to verify from the repository itself whether a Forge run has successfully landed.

## Approach
Add a single line to the root README.md documenting the Forge edit with the specified date. This will serve as a visible marker of successful Forge execution.

## Steps
1. Open README.md at the repository root
2. Add a new line containing the text "edited by forge 2026-08-05"
3. Place this line in a visible location (e.g., near the top or in a dedicated section)
4. Commit the change with an appropriate message

## Done when
README.md at the repository root contains both the text "edited by forge" and the date "2026-08-05" in the same line or adjacent text.

## Out of scope
- Source code modifications
- Test files
- Infrastructure files
- Other documentation files
- Any changes outside README.md
