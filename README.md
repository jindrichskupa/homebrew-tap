# homebrew-tap

Homebrew tap for [jindrichskupa](https://github.com/jindrichskupa)'s tools.

## Install

```bash
brew install --cask jindrichskupa/tap/franta
brew install jindrichskupa/tap/dictator
brew install jindrichskupa/tap/garm
brew install jindrichskupa/tap/helpers
```

Or tap first, then install:

```bash
brew tap jindrichskupa/tap
brew install --cask franta
brew install dictator
brew install garm
brew install helpers
```

## Available

| Package    | Type    | Description                                                                    | Source |
|------------|---------|--------------------------------------------------------------------------------|--------|
| `franta`   | cask    | Terminal UI for Apache Kafka                                                   | [jindrichskupa/franta](https://github.com/jindrichskupa/franta) |
| `dictator` | formula | One registry of Claude Code sessions across every repository                   | [jindrichskupa/dictator](https://github.com/jindrichskupa/dictator) |
| `garm`     | formula | Per-agent cloud credential broker with allowlists, TTLs, and JIT approval      | [jindrichskupa/garm](https://github.com/jindrichskupa/garm) |
| `helpers`  | formula | Modular bash/zsh shell helpers for Git, GitLab, AWS, Kubernetes, and Terraform | [jindrichskupa/helpers](https://github.com/jindrichskupa/helpers) |

`franta` is a cask because it ships prebuilt binaries without a background
service; `garm` is a formula so it can provide `brew services start garm`
(while still installing prebuilt binaries); `dictator` and `helpers` are
formulae because they are shell source.

After installing `dictator`, `garm`, or `helpers`, run `brew info <package>`
for the setup and service instructions printed in their caveats.

## Notes

Casks in `Casks/` and formulae in `Formula/` are generated automatically on
each upstream release — `franta` by [GoReleaser](https://goreleaser.com),
`dictator`, `garm`, and `helpers` by their release workflows — do not edit by
hand.
