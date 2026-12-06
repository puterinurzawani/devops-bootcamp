# CI/CD 4: GHCR, self-hosted runner, auto-deploy
- `build-push` job logs in to ghcr.io with `GITHUB_TOKEN` and pushes the image
- `permissions: packages: write` lets the workflow push to GHCR
- Add `ssm-user` to the `docker` group so Docker runs without sudo
- Self-hosted runner: download, `./config.sh`, then `sudo ./svc.sh install && sudo ./svc.sh start`
- `deploy` job uses `runs-on: self-hosted` and `docker compose up -d --pull always`
- `compose.yaml` uses `image:` from GHCR instead of `build: .`, so the EC2 only pulls
