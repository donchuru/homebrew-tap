# donchuru/homebrew-tap

Homebrew formulae for my tools.

```sh
brew install donchuru/tap/ledgers
```

| Formula | Description |
|---|---|
| [ledgers](https://github.com/donchuru/ledgers) | Plain-text journals you write and search from the terminal |

## Releasing a new version

After tagging a release in the tool's repo, point the formula at the new tag:

```sh
curl -fsSL https://github.com/donchuru/ledgers/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Then update `url` and `sha256` in `Formula/ledgers.rb` and push.
