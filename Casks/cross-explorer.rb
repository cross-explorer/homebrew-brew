cask "cross-explorer" do
  version "1.4.7"
  sha256 "cc715d77da72bd4bbf16293047a39896a99710c761bf8e2c149670f730b8f61a"

  url "https://downloads.crossexplorer.com/1.4.7/CrossExplorer-1.4.7-macos-universal.zip"
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  depends_on macos: :sonoma

  app "Cross Explorer.app"

  caveats "This beta is ad-hoc signed and has not been notarized by Apple."
end
