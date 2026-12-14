cask "cross-explorer" do
  version "1.4.9"
  sha256 "b5085d73b7632c1a3c9d6676e06bcdbebad47a4ac0e933b4817eb2a1d59e78db"

  url "https://downloads.crossexplorer.com/1.4.9/CrossExplorer-1.4.9-macos-universal.zip"
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  depends_on macos: :sonoma
  depends_on formula: "mpv"

  app "Cross Explorer.app"

  caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
end
