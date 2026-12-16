# Aryan Khurana’s Homebrew tap

I publish my command-line tools and macOS apps here through [Homebrew](https://brew.sh/).

## Add the tap

```sh
brew tap aryank1511/tap
```

## Install a package

Browse the two directories below. Each `.rb` file is an available package.
Replace `NAME` with the filename without `.rb`.

| Packages | Install command |
| --- | --- |
| [Command-line tools](./Formula) | `brew install aryank1511/tap/NAME` |
| [macOS apps](./Casks) | `brew install --cask aryank1511/tap/NAME` |

Using the full package name lets you [trust just that package](https://docs.brew.sh/Tap-Trust).

## Update a package

```sh
brew update
brew upgrade aryank1511/tap/NAME
```
