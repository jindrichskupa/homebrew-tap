# homebrew-tap

Homebrew tap for [jindrichskupa](https://github.com/jindrichskupa)'s tools.

## Install

```bash
brew install --cask jindrichskupa/tap/franta
brew install jindrichskupa/tap/dictator
brew install jindrichskupa/tap/helpers
```

Or tap first, then install:

```bash
brew tap jindrichskupa/tap
brew install --cask franta
brew install dictator
brew install helpers
```

## Available

| Package    | Type    | Description                                                                   | Source |
|------------|---------|-------------------------------------------------------------------------------|--------|
| `franta`   | cask    | Terminal UI for Apache Kafka                                                  | [jindrichskupa/franta](https://github.com/jindrichskupa/franta) |
| `dictator` | formula | One registry of Claude Code sessions across every repository                  | [jindrichskupa/dictator](https://github.com/jindrichskupa/dictator) |
| `helpers`  | formula | Modular bash/zsh shell helpers for Git, GitLab, AWS, Kubernetes, and Terraform | [jindrichskupa/helpers](https://github.com/jindrichskupa/helpers) |

`franta` is a cask because it ships prebuilt binaries; `dictator` and `helpers`
are formulae because they are shell source.

After installing `dictator` or `helpers`, run `brew info dictator` /
`brew info helpers` for the shell `source` and setup instructions printed in
their caveats.

## Notes

Casks in `Casks/` and formulae in `Formula/` are generated automatically on
each upstream release — `franta` by [GoReleaser](https://goreleaser.com),
`dictator` and `helpers` by their release workflows — do not edit by hand.
