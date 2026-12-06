# CI/CD 3: Secrets, variables
- Secret (`secrets.SHIPIT_TOKEN`): hidden, masked as `***` in logs
- Variable (`vars.BOARD_URL`): not secret, visible in settings and logs
- Set with `gh secret set` and `gh variable set --repo <owner>/<repo>`
- Wrong token: the board answers 401 unauthorized; right token: accepted and the ship appears
- `pull_request` trigger with `if:` conditions: test on PR, deploy only when merged
