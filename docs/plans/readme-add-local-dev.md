## Problem

README.md lacks instructions for running the application locally, making it unclear how to start the stack or what URL to use after startup.

## Approach

Add a "Local Development" section to README.md containing the existing Docker Compose startup command and the localhost URL. No code or configuration changes.

## Steps

1. Open `README.md`.
2. Add the following section (after any existing setup/overview content, before any other sections or at the end if none exist):

```markdown
## Local Development

Start the full stack using Docker Compose:

```bash
docker compose up --build
```

Once running, the application is available at: http://localhost
```

3. Save the file.

## Done when

`README.md` contains a "Local Development" section with the `docker compose up --build` command and the `http://localhost` URL, and no other files are modified.

## Out of scope

- Changes to Docker Compose files or any source code
- Adding prerequisites/installation instructions beyond what is asked
- Adding environment variable documentation or troubleshooting guides
- Modifying any existing README content
