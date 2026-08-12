I now have everything I need. The picture is clear:

- **LICENSE** already exists on the work branch (`flint/add-license-and-security-c84a6c`) with correct MIT text.
- **SECURITY.md** does not exist anywhere in the repo.
- The `agents.md` has no constraints that affect these two files.

## Problem

The repository has no `SECURITY.md`, so users have no documented channel for reporting vulnerabilities. (`LICENSE` is already present on the work branch with the MIT licence text, so only `SECURITY.md` needs to be created.)

## Approach

Add a single new file, `SECURITY.md`, at the repository root. It must contain a **"Reporting a vulnerability"** heading and a short paragraph explaining how to report security issues privately (e.g. via a GitHub private vulnerability report or a dedicated email). No existing files need to be modified.

## Steps

1. **Create `SECURITY.md` at the repo root** with the following content (adjust contact details to match the repo owner as appropriate):

   ```markdown
   # Security Policy

   ## Reporting a Vulnerability

   If you discover a security vulnerability in this project, please **do not** open a public GitHub issue.

   Instead, report it privately using one of the following methods:

   - **GitHub private vulnerability reporting**: Navigate to the *Security* tab of this repository and select *Report a vulnerability*.
   - **Email**: Send details to the repository maintainers. Contact information can be found in the repository's GitHub profile.

   Please include:
   - A description of the vulnerability and its potential impact.
   - Steps to reproduce or a proof-of-concept.
   - Any suggested remediation if you have one.

   We aim to acknowledge reports within **72 hours** and will work with you to understand and resolve the issue promptly. We will credit reporters in the release notes unless you prefer to remain anonymous.
   ```

2. **Verify `LICENSE`** already contains the full MIT licence text (confirmed: it does — no edit needed).

## Done when

- `SECURITY.md` exists at the repo root.
- `SECURITY.md` contains a `## Reporting a Vulnerability` heading (satisfying the "Reporting a vulnerability heading" requirement).
- `LICENSE` exists at the repo root and says MIT (already satisfied on the work branch).

## Out of scope

- Changes to any source code, migrations, Dockerfiles, or other configuration files.
- Adding a `CONTRIBUTING.md` or `CODE_OF_CONDUCT.md`.
- Modifying the existing `LICENSE` file (it is already correct).
