cask "cross-explorer" do
  version "1.4.11"
  sha256 "0175d12c19748218e89555c4646b3939e5377d2d8ab30eea880fe1ba073e0a0a"

  url "https://downloads.crossexplorer.com/1.4.11/CrossExplorer-1.4.11-macos-universal.zip"
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  depends_on macos: :sonoma
  depends_on formula: "mpv"

  app "Cross Explorer.app"

  caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
end
