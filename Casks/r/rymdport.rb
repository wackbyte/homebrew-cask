cask "rymdport" do
  arch arm: "arm64", intel: "x86_64"

  version "3.9.1"
  sha256 arm:    "f1a492e9b024a6dd68fdc2a909965f40dc898b66b07b4de5be5204e83bac9a08",
         x86_64: "daa654871ced61303bd35824d85d3422e3031aa3592b2cb20757346392792d44"

  url "https://github.com/Jacalz/rymdport/releases/download/v#{version}/rymdport-v#{version}-macOS-#{arch}.zip",
      verified: "github.com/Jacalz/rymdport/"
  name "Rymdport"
  desc "Easy encrypted file, folder, and text sharing between devices"
  homepage "https://rymdport.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Rymdport.app"

  zap trash: [
    "~/Library/Preferences/fyne/io.github.jacalz.rymdport",
  ]

  caveats <<~EOS
    According to https://github.com/Jacalz/rymdport/blob/main/README.md#running-on-macos-arm64-apple-silicon
    this app will not work with quarantine attributes on Apple Silicon.
  EOS
end
