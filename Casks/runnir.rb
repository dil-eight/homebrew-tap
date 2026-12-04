cask "runnir" do
  version "0.1.0-alpha.5"
  sha256 "323f215d631272aee9b13dbc5246992ffc83f440561941d3c453c980e98a1574"

  url "https://github.com/dil-eight/runnir/releases/download/v#{version}/Runnir-v#{version}.dmg",
      verified: "github.com/dil-eight/runnir/"
  name "Runnir"
  desc "Launch, test locally and watch GitHub Actions workflows"
  homepage "https://www.runnir.com/"

  livecheck do
    url "https://github.com/dil-eight/runnir.git"
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta)\.\d+)?)$/i)
    strategy :git
  end

  depends_on macos: :sequoia

  app "Runnir.app"

  zap trash: [
    "~/Library/Application Support/Runnir",
    "~/Library/Caches/com.runnir.app",
    "~/Library/Caches/Runnir",
    "~/Library/Logs/Runnir",
    "~/Library/Preferences/com.runnir.app.plist",
    "~/Library/Saved Application State/com.runnir.app.savedState",
  ]
end
