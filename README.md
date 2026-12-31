# homebrew-archi2likec4

[Homebrew](https://brew.sh) tap for [archi2likec4](https://github.com/Lenivvenil/archi2likec4), a command that converts an ArchiMate model saved by the coArchi plugin of Archi into [LikeC4](https://likec4.dev) `.c4` files.

## Install

```bash
brew tap Lenivvenil/archi2likec4
brew install archi2likec4
```

## Use

Run it in a repository that coArchi writes to. The first argument is the model directory, the second is where the `.c4` files go.

```bash
archi2likec4 architectural_repository/model output
cd output && npx likec4 start      # needs Node.js, shows the diagrams in a browser
```

`archi2likec4 --help` lists the options. The [README of the tool](https://github.com/Lenivvenil/archi2likec4#readme) describes the configuration.

## Upgrade and uninstall

```bash
brew upgrade archi2likec4

brew uninstall archi2likec4
brew untap Lenivvenil/archi2likec4
```

## Work on the formula

CI audits the formula, builds it on macOS and runs its test, which converts a small model. To do the same on a Mac with a clone of this repository:

```bash
brew tap Lenivvenil/archi2likec4 "$PWD"
brew audit --strict lenivvenil/archi2likec4/archi2likec4
brew install --build-from-source lenivvenil/archi2likec4/archi2likec4
brew test lenivvenil/archi2likec4/archi2likec4
```

Homebrew does not install Python dependencies by itself: each one needs a `resource` block. Version 1.3.0 has none. Versions after 1.3.0 depend on `defusedxml`, so the update to the next release has to add it:

```bash
brew update-python-resources lenivvenil/archi2likec4/archi2likec4
```
