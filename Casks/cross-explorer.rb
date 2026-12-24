cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.21"
    sha256 "6b9d3d900db30751e999544a93905a4cbbf6b4913439f3301ba26823b8202cfc"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.21"
    sha256 arm64_linux: "1939d30bfa3710788d3910e5424db93c2a05895bdbddb82df55634dd153f0113", x86_64_linux: "7931717486a1d9163dafbadf0717d7dd7d7123e05e2c35ae9c720160b1e0dd1d"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
