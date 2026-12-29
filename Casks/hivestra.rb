cask "hivestra" do
  # Both values are written by scripts/update-cask.sh from a published release. "UNRELEASED" cannot be installed.
  version "UNRELEASED"
  sha256 "UNRELEASED"

  url "https://github.com/samiselim/hivestra-releases/releases/download/v#{version}/Hivestra-#{version}-arm64.dmg"
  name "Hivestra"
  desc "Local workspace for AI coding agents"
  homepage "https://github.com/samiselim/hivestra-releases"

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
