## Problem

The README lacks any guidance on how to run the application locally, making onboarding harder for new contributors.

## Approach

Add a short "Local Development" section to the existing README.md with minimal, clear instructions covering prerequisites and how to start the app locally.

## Steps

1. Open `README.md`.
2. Add a new `## Local Development` section after the existing introduction/overview section.
3. In that section, add a short paragraph and a bullet list covering:
   - Prerequisites (e.g. Node.js version, Docker, or whatever the stack requires — infer from repo contents such as `package.json`, `docker-compose.yml`, etc.).
   - How to install dependencies (e.g. `npm install`).
   - How to start the application locally (e.g. `npm run dev` or `docker-compose up`).
4. Keep the addition under ~15 lines; no other files are touched.

## Done when

`README.md` contains a `## Local Development` section with accurate prerequisite and startup instructions that a new developer can follow without prior context.

## Out of scope

- Changes to any source code, configuration, or CI files.
- Adding tests or linting rules.
- Rewriting or restructuring any existing README content.
- Adding contribution guidelines or deployment instructions.
