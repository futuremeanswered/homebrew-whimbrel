cask "whimbrel" do
  version "0.9.103"
  sha256 "d991d65ad318d4a569b7ba08910195e3cc1607398932352d765be16e629a3b29"

  url "https://github.com/mpointer/whimbrel/releases/download/v#{version}/Whimbrel-#{version}-mac.zip"
  name "Whimbrel"
  desc "Private AI assistant for meeting notes and work memory"
  homepage "https://whimbrelapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Whimbrel updates itself; brew upgrade leaves it alone, and --greedy only reinstalls
  # when the app on disk is older than this cask.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Whimbrel.app"
end
