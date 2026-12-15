cask "scrollflip" do
  version "1.0.0"
  sha256 "7fc4dda08551ebc32ee2625700b20e4f1dad1cc5cbe1edd6782aa8fcfee3bd92"

  url "https://github.com/arizakevin/scrollflip/releases/download/v#{version}/ScrollFlip.zip"
  name "ScrollFlip"
  desc "Natural scrolling for the trackpad, traditional for the mouse"
  homepage "https://www.chelonelabs.xyz/tools/scrollflip"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ScrollFlip.app"

  uninstall quit: "com.chelonelabs.scrollflip"

  zap trash: "~/Library/Preferences/com.chelonelabs.scrollflip.plist"
end
