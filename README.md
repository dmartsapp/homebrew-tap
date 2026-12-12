# dmartsapp/tap

Homebrew formulae for [dmartsapp](https://github.com/dmartsapp)'s tools, on macOS and Linux.

```sh
brew install dmartsapp/tap/shint
```

| Formula | What | Docs |
|---|---|---|
| `shint` | Network checks in one command: ping, ports, web, DNS, TLS and more | [shint.dmarts.app](https://shint.dmarts.app/) |

`brew upgrade shint` moves to the newest release. Shell completions for bash, zsh and fish come with it.

## How a formula gets here

Each formula installs the project's own release binaries, checked against the release's SHA-256 files. shint's release workflow writes `Formula/shint.rb` for every release and pushes it here; nobody edits it by hand. The workflow in this repository installs and tests every formula on macOS and Linux on each push.
