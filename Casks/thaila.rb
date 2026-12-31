cask "thaila" do
  version "1.0.0-beta.2"
  sha256 "ca044918840abf7d80e9fa19cb331d9e4105937a702766412883951c95055de1"

  url "https://github.com/sahilverma-dev/thaila/releases/download/v#{version}/Thaila-1.0.0.dmg"
  name "Thaila"
  desc "Open-source floating drop shelf for macOS"
  homepage "https://github.com/sahilverma-dev/thaila"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Thaila.app"

  zap trash: [
    "~/Library/Application Support/Thaila",
    "~/Library/Preferences/com.sahilver.dev.thaila.plist",
  ]
end
