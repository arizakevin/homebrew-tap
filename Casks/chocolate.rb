cask "chocolate" do
  version "1.0.1"
  sha256 "7a3687eafd138bcd1fe2527a84785bf0a107969d645d1bc072c47bf1413d667c"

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
