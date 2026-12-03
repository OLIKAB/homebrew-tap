# The Homebrew cask for Bridge, published as Casks/bridge.rb in OLIKAB/homebrew-tap by
# `./build.sh --release`, which fills in the version and the zip's checksum. Edit it here, not in the tap:
# the next release overwrites the tap's copy. Homebrew 7 loads other taps' casks only once trusted, so the
# install is `brew trust --tap olikab/tap && brew install --cask olikab/tap/bridge`. The token can't be
# just "bridge" in homebrew/cask, where Quixel Bridge has it.
cask "bridge" do
  version "1.2.4"
  sha256 "de93d078d7d7ae2d5c45359039df9fb1cf5817f134f93ca1a4088e6817dc77f3"

  url "https://github.com/OLIKAB/bridge/releases/download/bridge-v#{version}/Bridge-#{version}.zip"
  name "Bridge"
  desc "Menu bar app for git repositories, dev servers and coding agents"
  homepage "https://bridge.olikab.com/"

  livecheck do
    url :url
    regex(/^bridge-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  # Bridge updates itself from GitHub Releases (AppUpdate), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "Bridge.app"

  uninstall quit: "com.olikab.bridge"

  zap trash: [
    "~/Library/Application Support/Bridge",
    "~/Library/Caches/com.olikab.bridge",
    "~/Library/Preferences/com.olikab.bridge.plist",
  ]
end
