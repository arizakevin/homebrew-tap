cask "ocaso" do
  version "1.0.1"
  sha256 "e47c1a9913ca5304b9c94a6465e823a89b763169bfa0531613b8e716c3a414cd"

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
