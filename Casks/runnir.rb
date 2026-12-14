cask "runnir" do
  version "0.1.0-alpha.6"
  sha256 "dba2696a9ab2b043005d6135604d5197e54a00b88fdbf4bda541b2776228b5a1"

  url "https://github.com/dil-eight/runnir/releases/download/v#{version}/Runnir-v#{version}.dmg"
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
