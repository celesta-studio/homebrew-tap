# Celesta Homebrew Tap

Install [Celesta](https://celesta.natsuneko.cat/en/) on an Apple Silicon Mac running macOS 26 (Tahoe) or later.

```sh
brew install --cask celesta-studio/tap/celesta
```

Open Celesta from Applications after installation.

## Install only the CLI

For CI, servers, headless machines, and agents, `celesta-cli` installs the `celesta` and `celesta-exporter` commands without the editor. It runs on Apple Silicon Macs with macOS 26 (Tahoe) or later and on x86-64 Linux, and it can be installed beside the cask.

```sh
brew install celesta-studio/tap/celesta-cli
celesta --version
```

On Linux, rendering also needs a Vulkan driver and libatomic from your distribution, for example on Ubuntu:

```sh
sudo apt-get install libatomic1 libvulkan1 mesa-vulkan-drivers
```

## Upgrade

```sh
brew update
brew upgrade --cask celesta-studio/tap/celesta
brew upgrade celesta-studio/tap/celesta-cli
```

## Uninstall

```sh
brew uninstall --cask celesta-studio/tap/celesta
brew uninstall celesta-studio/tap/celesta-cli
```

## Pre-releases

The beta channel follows the newest release, pre-releases (such as
`0.12.0-beta.1`) included, so a release newer than its beta moves it too.

```sh
brew install --cask celesta-studio/tap/celesta@beta
brew install celesta-studio/tap/celesta-cli-beta
```

`celesta@beta` installs the same app as `celesta`, and `celesta-cli-beta` the
same commands as `celesta-cli`: uninstall one before installing the other.

The release workflow of [Celesta](https://github.com/celesta-studio/Celesta)
sets the `version` and `sha256` lines of every cask and formula here; edit
the rest by hand.
