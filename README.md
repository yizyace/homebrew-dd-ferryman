# homebrew-dd-ferryman

Homebrew tap for [dd-ferryman](https://github.com/yizyace/dd_ferryman) — local DNS + HTTPS for `.test` domains on macOS.

## Install

```bash
brew tap yizyace/dd-ferryman
brew install dd-ferryman
```

## Usage

```bash
# Once per Mac, and when coming from 0.1: set everything up
sudo dd-ferryman install

# After any other upgrade: switch to the new version, without sudo
dd-ferryman install
```
