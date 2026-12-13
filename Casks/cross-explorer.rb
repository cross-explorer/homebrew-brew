cask "cross-explorer" do
  version "1.4.6"
  sha256 "41a21cf966013f9061c0d5d8c46571a0d7b823fcecc731852ebb74f232600414"

  url "https://downloads.crossexplorer.com/1.4.6/CrossExplorer-1.4.6-macos-universal.zip"
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  depends_on macos: :sonoma

  app "Cross Explorer.app"

  caveats "This beta is ad-hoc signed and has not been notarized by Apple."
end
