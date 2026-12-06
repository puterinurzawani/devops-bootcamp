# CI/CD 1: Workflow, job, Pages
- A workflow lives in `.github/workflows/*.yaml`; GitHub only reads that folder
- `on: [push, workflow_dispatch]` runs on every push or from the Run workflow button
- A job runs on a fresh `ubuntu-latest` machine; steps run in order
- Pages deploy needs `permissions: pages: write` and `id-token: write`
- Split build and deploy into two jobs (`needs: build`) so the artifact exists before deploy
