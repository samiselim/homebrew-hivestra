# Homebrew tap of Hivestra

Needs a Mac with Apple Silicon and macOS 14 or newer.

> **Not installable yet.** There is no published release of Hivestra, so the cask says `UNRELEASED`. The repository of the app is also private, and Homebrew cannot download from a private release.

## Install
```
brew tap samiselim/tap
brew trust --cask samiselim/tap/hivestra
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
For the owner. Publish the release first ([app repository](https://github.com/samiselim/hivestra), workflow **Release Hivestra**), then, with `gh` signed in:
```
git switch main && git pull
git switch -c release/<version>
scripts/update-cask.sh <version>
git commit -am "hivestra <version>"
git push -u origin HEAD
gh pr create --fill
```
The script takes exactly the version you name. It downloads the disk image of that published release and writes the cask only if the checksum of the file, `SHA256SUMS` and GitHub agree. A missing release, a draft, a missing file or a different checksum stops it, and the cask stays as it was. It never commits, publishes or merges.
