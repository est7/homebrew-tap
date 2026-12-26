# Homebrew Tap

Homebrew tap for est7 tools.

Install `skills-switch` directly from this tap:

```sh
brew install est7/tap/skills-switch
```

The `skills-switch` formula follows the latest stable GitHub release through an hourly workflow. Maintainers can also dispatch the workflow with an explicit stable tag (`vX.Y.Z`). Tags with a pre-release or build suffix are rejected.

`corex` (AMQ messaging between coding agents in Rex terminals; depends on `avivsinai/tap/amq`) moved to [loaful/homebrew-tap](https://github.com/loaful/homebrew-tap). Install it from there, then set up its hooks:

```sh
brew install avivsinai/tap/amq loaful/tap/corex
corex install setup
```

Existing installs from this tap migrate through this tap's `tap_migrations.json`. When `loaful/tap` is already tapped, the next `brew update` (which `brew upgrade` runs) moves them there. Otherwise Homebrew does not tap an untrusted tap on its own; it prints the commands that finish the move:

```sh
brew tap loaful/tap
brew trust loaful/tap/corex
brew reinstall corex
```

Install `rex-history` (Cmd+Shift+C shows a Rex pane's full history, including Claude Code, Codex, pi and agy transcripts, in a floating Neovim), then load it from your Rex `init.lua` with the `dofile` line `brew info rex-history` prints:

```sh
brew install est7/tap/rex-history
```

Its formula is updated by hand for each tag of [est7/rex-history](https://github.com/est7/rex-history): the tag's source tarball URL and its `sha256`.

Install `rex-amq-ui` (Cmd+Shift+A floating Crew and Epics cockpit panel for Rex sessions; install `corex` above first so Homebrew trusts its dependency), then load it from your Rex `init.lua` with the `dofile` line `brew info rex-amq-ui` prints:

```sh
brew install loaful/tap/corex est7/tap/rex-amq-ui
```

Its formula is updated by hand for each release of [est7/rex-amq-ui](https://github.com/est7/rex-amq-ui): new release URLs and the `sha256` values from the release's `SHA256SUMS`.
