# homebrew-tap

Homebrew tap and winget source for my tools.

```bash
brew install PeronGH/tap/<name>
```

On Windows, add the source once from an administrator terminal, then install:

```powershell
winget source add -n peron -a https://winget.ihack.uk -t Microsoft.Rest
winget install <name> -s peron
```

Each package is described by `packages/<name>.json`. `src/worker.ts` serves them as a winget REST source, which Cloudflare deploys on every push.

## Updating packages

```bash
bun src/update.ts [name...]
```

For the named packages, or all of them, this fetches the version and hashes from the latest GitHub release, generates `Formula/<name>.rb`, and commits the result. Release workflows do this and push with:

```yaml
- uses: PeronGH/homebrew-tap@main
  with:
    package: <name>
    deploy-key: ${{ secrets.TAP_DEPLOY_KEY }}
```

## Adding a package

Releases must be tagged `v<version>` and contain bare binaries named `<name>-<os>-<arch>[.exe]`, using Go's OS and architecture names.

1. Create `packages/<name>.json` with `repo`, `description` and `license`, and register it in `packages/index.ts`.
2. Run `bun src/update.ts <name>`.
