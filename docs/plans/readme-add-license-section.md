## Problem

The `README.md` file in the repository does not include a license section. This makes it unclear to contributors and users under what terms the code can be reused.

## Approach

We will append a "## License" section to the end of the `README.md` file, stating that the project is licensed under the MIT License. This change will provide clear licensing information without altering any other part of the repository.

## Steps

1. Checkout the `main` branch.
2. Open the `README.md` file.
3. Append the following text to the end of the file:
   ```
   ## License

   This project is licensed under the MIT License.
   ```
4. Commit the change with a descriptive commit message, e.g., "Add MIT License section to README.md".
5. Push the commit to the `main` branch.

## Done when

`README.md` contains a "## License" heading followed by a sentence stating: "This project is licensed under the MIT License."

## Out of scope

- Adding a `LICENSE` file.
- Changing any code files.
- Modifying or touching CI configurations.
