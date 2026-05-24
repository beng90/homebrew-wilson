cask "wilson" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "66f70d897ba4dac88b252e753b547938f85add7bc7ff2087d1a9c39389d2be9f"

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
