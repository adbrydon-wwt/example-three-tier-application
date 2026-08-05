## Problem

The autonomous coding agent needs to read the README.md file at the repository root and identify its first heading without making any modifications to the codebase.

## Approach

Navigate to the repository root, locate and read the README.md file, parse its content to identify the first heading (marked with `#` in markdown), and report it back.

## Steps

1. Read the file `README.md` from the repository root
2. Parse the content to find the first line starting with `#` (markdown heading syntax)
3. Extract and report the heading text
4. Verify no files were modified during the process

## Done when

The agent has successfully identified and reported the first heading from README.md without modifying any files in the repository.

## Out of scope

- Modifying any files in the repository
- Analyzing content beyond the first heading
- Making changes to the base branch or creating new branches
