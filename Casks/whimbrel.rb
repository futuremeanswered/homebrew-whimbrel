cask "whimbrel" do
  version "0.9.100"
  sha256 "db2315c18ed04d10430f05647aa20b22937bb2d6a7aa7b76b291af6ff67d249d"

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
