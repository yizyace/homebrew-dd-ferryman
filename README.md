# homebrew-dd-ferryman

Homebrew tap for [dd-ferryman](https://github.com/yizyace/dd_ferryman) — local DNS + HTTPS for `.test` domains on macOS.

## Install

```bash
brew install yizyace/dd-ferryman/dd-ferryman
```

Use the full name. It tells Homebrew that you trust this formula, which it has required for formulae from other taps since version 6.

## Usage

```bash
# Once per Mac, and when coming from 0.1: set everything up
sudo dd-ferryman install

# After any other upgrade: switch to the new version, without sudo
dd-ferryman install
```
