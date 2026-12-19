cask "ocaso" do
  version "1.0.2"
  sha256 "2d3a98a05f246116a0c3b0f2e972fad08ea31cda837f5109cc711a1cbc31f9aa"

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
