cask "wilson" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "de7ba347c12ac09827161f9a91bbe3d3dce8a48c9ab5d8cd8b5ea47ba30a5b26"

  url "https://github.com/beng90/wilson-js/releases/download/v#{version}/Wilson-#{version}-#{arch}.dmg"
  name "Wilson"
  desc "Wilson Desktop Client — AI chat for macOS"
  homepage "https://github.com/beng90/wilson-js"

  app "Wilson.app"

  zap trash: [
    "~/Library/Application Support/Wilson",
    "~/Library/Logs/Wilson",
    "~/Library/Preferences/com.wilson.app.plist",
    "~/Library/Saved Application State/com.wilson.app.savedState",
    "~/.wilson",
  ]
end
