cask "timeglade" do
  version "1.0.0"
  sha256 "f6ebf2899e1bc4dd3767e73fccb0cfe032305edbe1798be2d3886f82d5929c75"

  url "https://github.com/arizakevin/timeglade/releases/download/v#{version}/Timeglade.zip"
  name "Timeglade"
  desc "Automatic time tracker for projects, apps and websites"
  homepage "https://www.chelonelabs.xyz/tools/timeglade"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Timeglade.app"

  uninstall quit: "com.chelonelabs.timeglade"

  zap trash: [
    "~/Library/Application Support/Timeglade",
    "~/Library/Preferences/com.chelonelabs.timeglade.plist",
  ]
end
