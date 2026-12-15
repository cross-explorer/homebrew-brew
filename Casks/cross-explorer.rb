cask "cross-explorer" do
  version "1.4.12"
  sha256 "5497c816df97f45e3852829f95a491bac7cd844f36339cb77c270c3aaf2c94df"

  url "https://downloads.crossexplorer.com/1.4.12/CrossExplorer-1.4.12-macos-universal.zip"
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  depends_on macos: :sonoma
  depends_on formula: "mpv"

  app "Cross Explorer.app"

  caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
end
