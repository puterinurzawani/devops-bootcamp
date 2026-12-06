# CI/CD 2: Test gate, branch protection
- `npm run test` exits 0 on pass and 1 on fail; Actions uses the exit code to mark a step
- Put `npm run test` before `npm run build` so a broken config never gets built
- Branch protection on `main` requires the `test` check to pass before merging
- A failing PR shows `BLOCKED`; fixing the config turns it `CLEAN` and the merge goes through
