cask "whimbrel" do
  version "0.9.101"
  sha256 "97fefe96274ca4c39fa4c526abecd9df11af5f6c4324da2b444f8aaaa74324dd"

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
