cask "hivestra" do
  version "4.0.0"
  sha256 "51c2b0a24c02157e291b1e3673299a5ddc8946a2074c73ae4fa1fd8c0d8553f1"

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

    4.0.0 is a new installation. It does not open data or workspaces of an
    earlier release candidate. Before first opening it, move
    ~/Library/Application Support/Hivestra to a safe place.

    Release notes:
    https://github.com/samiselim/homebrew-hivestra/releases/tag/v4.0.0
  EOS
end
