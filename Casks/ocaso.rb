cask "ocaso" do
  version "1.0.0"
  sha256 "2e258cd3425a5e3ec8e8173adb96de995e553e209d0c531be846b11c92e17cdc"

  url "https://github.com/arizakevin/ocaso/releases/download/v#{version}/Ocaso.zip"
  name "Ocaso"
  desc "Dark mode for every website in Safari"
  homepage "https://www.chelonelabs.xyz/tools/ocaso"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Ocaso.app"

  uninstall quit: "com.chelonelabs.ocaso"

  zap trash: [
    "~/Library/Containers/com.chelonelabs.ocaso",
    "~/Library/Containers/com.chelonelabs.ocaso.Extension",
  ]

  caveats <<~EOS
    Turn Ocaso on in Safari: Settings, Extensions, Ocaso, then Always Allow on Every Website.
  EOS
end
