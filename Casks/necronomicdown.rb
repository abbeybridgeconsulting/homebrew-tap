cask "necronomicdown" do
  version "0.1.1"
  sha256 "c20fd78498d628d5665b3058411967a301a654b18b018f2979e56895dcb26c5a"

  url "https://raw.githubusercontent.com/abbeybridgeconsulting/necronomicdown-releases/6978e57bc35d213858c69e269fc159b68c5010bf/downloads/v#{version}/Necronomicdown_#{version}_aarch64.dmg"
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
