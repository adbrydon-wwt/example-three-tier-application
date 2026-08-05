## Problem

The repository `adbrydon-wwt/example-three-tier-application` lacks a clear indicator in its `README.md` that the current setup or code might be used for smoke testing purposes. Adding a harmless comment to the `README.md` will help clarify this intent for anyone reviewing the repository, especially when operating from the `main` branch.

## Approach

We will modify the `README.md` file by appending a comment at the end of the file. The comment will be concise and non-intrusive, ensuring it doesn’t interfere with existing content or functionality. This change will be made directly on the `main` branch.

## Steps

1. Checkout the `main` branch locally or access it directly via the web interface.
2. Open the `README.md` file for editing.
3. Navigate to the end of the file, just before the closing ````` marker if present, or simply append to the last line.
4. Add the following comment line:
   ```markdown
   # This is a smoke test
   ```
5. Save the changes to `README.md`.
6. Commit the change with a clear commit message such as: `docs: add smoke test comment to README`.
7. Push the commit to the `main` branch on the remote repository.

## Done when

- The `README.md` file in the `main` branch contains the line `# This is a smoke test`.
- The change is committed and pushed to the remote repository.
- No existing functionality or content in `README.md` is altered apart from the addition of the specified comment.

## Out of scope

- Modifying any other files besides `README.md`.
- Changing any code logic or functionality within the application.
- Adding additional documentation or explanations beyond the single comment.
- Performing any testing or verification beyond confirming the presence of the comment in `README.md`.
