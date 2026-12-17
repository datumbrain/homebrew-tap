# Datum Brain Homebrew tap

Apps and tools from [Datum Brain](https://datumbrain.com), installed with
[Homebrew](https://brew.sh).

| App | What it is | Install |
|---|---|---|
| [docko](https://github.com/datumbrain/docko) | A stupidly simple Docker manager for macOS | `brew install --cask datumbrain/tap/docko` |
| [keyprobe](https://github.com/datumbrain/keyprobe) | Check whether LLM API keys work, have credit, and which models they reach | `brew install datumbrain/tap/keyprobe` |

## Using it

With docko as the example:

    brew install --cask datumbrain/tap/docko     # install
    brew upgrade --cask docko                    # update
    brew uninstall --cask docko                  # remove
    brew uninstall --zap --cask docko            # remove, with its settings and caches

Already installed an app from its DMG? Quit it, then let Homebrew replace that copy:

    brew install --cask --force datumbrain/tap/docko

## About the casks

Each cask downloads the app's signed and notarized DMG from its GitHub releases and
checks it against a SHA-256 checksum.

Something wrong with an app? Open an issue in that app's own repository, linked above.
