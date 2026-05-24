cask "wilson" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "08cf77999262f50c9807b00cc835c8c7a01095a160c19110533c9714b3bd2851"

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
