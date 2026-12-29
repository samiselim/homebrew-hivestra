# Hivestra for Mac

Hivestra is a local-first Mac app for building AI agents and directing their work. This repository holds the Homebrew cask and, under [Releases](https://github.com/samiselim/homebrew-hivestra/releases), the disk images. The source is not public.

Needs a Mac with Apple Silicon and macOS 14 or newer.

## Install
```
brew tap samiselim/hivestra
brew trust --cask samiselim/hivestra/hivestra
brew install --cask hivestra
```
Homebrew 6 and newer loads a cask from another tap only after you trust it. Older versions do not know `brew trust`; leave that line out.

Hivestra is not notarized by Apple, so macOS blocks the first start. Open it once, then choose System Settings, Privacy & Security, **Open Anyway**. Do not switch Gatekeeper off.

## Upgrade
```
brew update
brew upgrade --cask hivestra
```

## Remove
```
brew uninstall --cask hivestra
```
Your data stays in `~/Library/Application Support/Hivestra`. With `--zap` it goes to the Trash too. Your workspaces stay where you made them.

## After each release of Hivestra
For the owner. The disk image has to be published in the [releases of this repository](https://github.com/samiselim/homebrew-hivestra/releases) first. Then, with `gh` signed in:
```
git switch main && git pull
git switch -c release/<version>
scripts/update-cask.sh <version>
git commit -am "hivestra <version>"
git push -u origin HEAD
gh pr create --fill
```
The script takes exactly the version you name. It downloads the disk image of that published release and writes the cask only if the checksum of the file, `SHA256SUMS` and GitHub agree. A missing release, a draft, a missing file or a different checksum stops it, and the cask stays as it was. It never commits, publishes or merges.
