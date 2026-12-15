cask "chocolate" do
  version "1.0.0"
  sha256 "1cdf9abfb43af8a464e4528a5d431bd2c082bec37f3db637d9c838b3cf8d35a2"

  url "https://github.com/arizakevin/chocolate/releases/download/v#{version}/Chocolate.zip"
  name "Chocolate"
  desc "Keeps the computer awake, also with the lid closed"
  homepage "https://www.chelonelabs.xyz/tools/chocolate"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Chocolate.app"
  binary "#{appdir}/Chocolate.app/Contents/Resources/chocolate"

  uninstall quit: "com.chelonelabs.chocolate"

  zap trash: [
    "~/Library/Application Support/Chocolate",
    "~/Library/Preferences/com.chelonelabs.chocolate.plist",
  ]
end
