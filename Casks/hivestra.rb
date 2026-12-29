cask "hivestra" do
  # Both values are written by scripts/update-cask.sh from a published release. "UNRELEASED" cannot be installed.
  version "4.0.0-rc.6"
  sha256 "05e895d90da1cf75842a1d06f671b2e5a646b1fcf5ae23841a0b5ea74c77e28c"

  url "https://github.com/samiselim/homebrew-hivestra/releases/download/v#{version}/Hivestra-#{version}-arm64.dmg"
  name "Hivestra"
  desc "Local workspace for AI coding agents"
  homepage "https://github.com/samiselim/homebrew-hivestra"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hivestra.app"

  uninstall quit: "local.hivestra.app"

  zap trash: "~/Library/Application Support/Hivestra"

  caveats <<~EOS
    Hivestra is not notarized by Apple, so macOS blocks its first start.
    Open it once, then choose System Settings > Privacy & Security > Open Anyway.
    Do not switch Gatekeeper off.
  EOS
end
