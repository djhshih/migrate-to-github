# Migration to GitHub

Scripts for migrating from one Git host to GitHub

- Clone repo from source Git host website
- Use `gh` for creating GitHub repo and pushing to new repo

## Workflow

Create a table of repos and its visibility, separated by space (see `repos.txt`)

Run `login.sh` to log into GitHub.

Run `migrate-all.sh`.

The scripts will fail on first error.
Fix any encountered errors with a repo manually.
Sometimes, `gh` may fail randomly. In this case, remove the local repo and re-run.
Then, re-run `migrate-all`.sh to continue onto the next repo.

