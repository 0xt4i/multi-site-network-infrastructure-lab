# Git and GitHub workflow

## Initialize the local repository

Open Git Bash or another shell in the scaffold root. Fill in the year and copyright holder in [LICENSE](../LICENSE) after confirming ownership of the material you plan to publish. Keep raw exports, credentials, backups, and unpublished screenshots in a private directory. Review the [evidence publishing checklist](../evidence/README.md) before staging.

```bash
git init -b main
git status --short --ignored
git add -- .gitattributes .gitignore LICENSE README.md bootstrap.sh docs topology configurations ansible scripts tests troubleshooting evidence learning-notes milestones
git diff --cached --stat
git diff --cached
git commit -m "chore: scaffold multi-site network infrastructure lab"
```

Set your Git author name and email if Git prompts for them. Use `git diff --cached` before every commit to catch secrets, output containing identifiers, or material you lack permission to redistribute.

## Push to GitHub

Create an empty GitHub repository named `multi-site-network-infrastructure-lab`. Select the intended visibility and leave GitHub's README, license, and ignore-file initialization options unchecked. Authenticate with your chosen GitHub method first. Replace `YOUR-ACCOUNT` with your account or organization name before running these commands. [GitHub guide to importing local code](https://docs.github.com/en/migrations/importing-source-code/using-the-command-line-to-import-source-code/adding-locally-hosted-code-to-github)

```bash
git remote add origin https://github.com/YOUR-ACCOUNT/multi-site-network-infrastructure-lab.git
git remote -v
git push -u origin main
```

Open the remote README and spot-check the diagram, relative links, and initial progress states.

## Suggested commit strategy

Use one commit for a coherent design, implementation, or evidence update. Keep milestone work on a short-lived branch if you want a review point before updating `main`. Link the evidence and update milestone progress once the corresponding checks pass.

| Stage | Example commit message |
| --- | --- |
| Scaffold | `chore: scaffold multi-site network infrastructure lab` |
| First build | `docs: record EVE-NG node sizing and interface mappings` |
| Feature verified | `docs: record IPsec tunnel establishment and forwarding checks` |
| Fault isolated | `docs: document VLAN mismatch and recovery evidence` |
| Automation verified | `test: add reviewed BGP validation and rerun evidence` |
| Portfolio review | `docs: publish as-built architecture and lab limitations` |

For ongoing work, use `git add -- <reviewed-paths>` with your actual file paths. If a credential is ever committed, revoke or rotate it and follow GitHub's removal procedure. [GitHub guide to removing sensitive data](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)
