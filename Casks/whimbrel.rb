cask "whimbrel" do
  version "0.9.99"
  sha256 "1932e7070af691db2479e75d1e5376f8ad44a9601a702162bb433a891e60cc84"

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
