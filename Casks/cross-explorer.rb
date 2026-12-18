cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.16"
    sha256 "d3564f71fee48927bbd9102cd139a63c18a5f452e7eba88266691125d34d1df2"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.16"
    sha256 arm64_linux: "b18bc4c9fa502b721f84f6e64403e56ce59363e66c079f12e707b68822ffdd48", x86_64_linux: "8623bcbcfd6d1d37922b9bf5a377d773c3928a28c1281f49cb711157e047e9c0"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
