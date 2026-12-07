# ESF staging acceptance target

This repository is the live staging target for the ESF forge-native change
factory acceptance. It is intentionally trivial: the factory's conformance
agent changes `greeting.py`, the repository's `build.sh` and `test.sh` are the
deterministic gates, and `.github/workflows/deploy.yml` records the deployment
for the factory's independent observation.

The deploy workflow is dispatched by the local staging deploy adapter with the
merged revision. It creates a GitHub deployment for that revision and marks it
successful, so the adapter can observe a revision and a generation.
