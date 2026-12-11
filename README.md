# donchuru/homebrew-tap

Homebrew formulae for my tools.

```sh
brew install donchuru/tap/ledgers
```

| Formula | Description |
|---|---|
| [ledgers](https://github.com/donchuru/ledgers) | Plain-text journals you write and search from the terminal |

## Releasing a new version

1. Tag a release in the tool's repo.
2. Within a day, the `brew bump` workflow opens a pull request here pointing the formula at the new tag. To do it by hand instead, update `url` and `sha256` in the formula; get the checksum with:

   ```sh
   curl -fsSL https://github.com/donchuru/ledgers/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```

3. The `brew test-bot` checks on that pull request build the bottles (prebuilt packages, so installs skip compiling). Once they pass, publish them:

   ```sh
   gh workflow run publish.yml -R donchuru/homebrew-tap -f pull_request=<number>
   ```

   This uploads the bottles to a release in this repo, adds them to the formula and pushes to `main`.
