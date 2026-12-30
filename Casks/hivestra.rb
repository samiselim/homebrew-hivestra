cask "hivestra" do
  # Both values are written by scripts/update-cask.sh from a published release. "UNRELEASED" cannot be installed.
  version "4.0.0-rc.7"
  sha256 "0e59deee8db23e3954f105f8b5032fa27083d668e5da5a1ce85e9c596a34c633"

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

    4.0.0-rc.7 is a new installation. It does not open data or workspaces of an
    earlier release candidate. Before first opening it, move
    ~/Library/Application Support/Hivestra to a safe place.

    This is a release candidate with known open issues:
    https://github.com/samiselim/homebrew-hivestra/releases/tag/v4.0.0-rc.7
  EOS
end
