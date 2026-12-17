cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.15"
    sha256 "b491b396f602d0850f7ea27b1cb8bfe3d3af039bf16eedc26cb20e568049d45b"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.15"
    sha256 arm64_linux: "fd0952dc592f128b7bbc5654be18e652043a7984d27639a6db74efad8ce4fadb", x86_64_linux: "79673760f227f09f4b49c585ce7a70c6491d5a12131211061664a21b8283a9ee"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
