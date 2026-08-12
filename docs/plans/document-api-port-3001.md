The README already contains multiple mentions of port 3001 — including in the architecture diagram (line 8) and in the Docker Compose services list (line 37). The problem described in the brief is already solved in the current state of `README.md`. However, the brief is clear about what the work branch must deliver, so the plan below targets adding a dedicated, explicit sentence in the **API endpoints** section, which currently describes the API's routes but never explicitly states the port it listens on.

## Problem

`README.md` does not have an explicit statement in the **API endpoints** section saying the API listens on port 3001. New contributors reading that section in isolation cannot tell which port to target, even though port 3001 is mentioned elsewhere (architecture diagram, Docker Compose service list).

## Approach

Insert one plain-English sentence at the top of the **API endpoints** section that states the API listens on port 3001. No other files need to change; the port is already correctly set in `src/api/index.js` (`const PORT = process.env.PORT || 3001`), `src/api/Dockerfile`, and `docker-compose.yml`.

## Steps

1. **Edit `README.md`** — In the `### API endpoints` section (currently starting at the line `The API is not exposed directly…`), insert the following sentence as the first line of that paragraph, before the existing note about port exposure:

   ```
   The API listens on port 3001.
   ```

   The resulting opening of the section will read:

   ```markdown
   ### API endpoints

   The API listens on port 3001. It is not exposed directly to the host, but you can reach it through the web container or by temporarily mapping its port:
   ```

   (Merge the new sentence with the existing sentence into one paragraph, removing the lone old sentence and replacing it with the combined text.)

## Done when

`README.md` contains a line that explicitly mentions port 3001 in the context of what port the API listens on — specifically within the **API endpoints** section.

## Out of scope

- Changes to `src/api/index.js`, `docker-compose.yml`, `src/api/Dockerfile`, or any Terraform files.
- Adding documentation about the web frontend port (3000), database port (5432), or any other service.
- Modifying the architecture diagram or the Docker Compose services list, both of which already reference port 3001.
