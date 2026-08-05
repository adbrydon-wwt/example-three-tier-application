## Problem
The `README.md` file for the three-tier application does not include instructions for local development. New developers or those wanting to run the application locally need clear, concise documentation to get started quickly using Docker Compose. The brief requires adding a **Local Development** section with the existing Docker Compose startup command and the localhost URL where the application can be accessed.

## Approach
We will update only the `README.md` file by appending a new **"Local Development"** section at the end of the file. This section will include:
- The Docker Compose command to start the application locally.
- The URL to access the application after it has started.

No code changes, configurations, or behavior modifications will be made—only documentation will be updated.

## Steps
1. Open `README.md` in the repository.
2. Locate the end of the file (after all existing content).
3. Add a new section titled `## Local Development`.
4. Under this section, add the following content:
   ```markdown
   ### Getting Started Locally

   Use Docker Compose to start the full stack application:

   ```bash
   docker-compose up --build
   ```

   The application will be available at: [http://localhost:8080](http://localhost:8080)
   ```
5. Save and commit the change to the `main` branch.

## Done when
- The `README.md` file contains a new **"Local Development"** section.
- The section includes the exact Docker Compose command (`docker-compose up --build`) and the localhost URL (`http://localhost:8080`).
- No other files have been modified.
- The change is committed and pushed to the `main` branch.

## Out of scope
- Adding or modifying any code, Docker files, or configurations.
- Testing the command or verifying the URL works.
- Adding any additional instructions, explanations, or sections beyond the required Local Development content.
- Any deployment, CI/CD, or infrastructure changes.
