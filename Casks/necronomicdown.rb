cask "necronomicdown" do
  version "0.1.2"
  sha256 "100f0ae9e8ea9e14433bced980891ca0be58018d6b8a49fd26d80449eb2a9d85"

  url "https://github.com/abbeybridgeconsulting/necronomicdown-releases/releases/download/v#{version}/Necronomicdown_#{version}_aarch64.dmg"
  name "Necronomicdown"
  desc "Local Markdown reader and editor"
  homepage "https://github.com/abbeybridgeconsulting/necronomicdown-releases"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Necronomicdown.app"

  caveats <<~EOS
    Necronomicdown is ad hoc signed and not notarised by Apple.
    If macOS blocks its first launch, open System Settings > Privacy & Security
    and select Open Anyway after attempting to open the app.

    To enable Finder previews, turn on Markdown Reader Preview in
    System Settings > General > Login Items & Extensions > Quick Look.
  EOS
end
