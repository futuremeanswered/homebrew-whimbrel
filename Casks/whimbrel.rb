cask "whimbrel" do
  version "0.9.102"
  sha256 "95b53156422faa466d7372301f0f2a2a8f9c8df5251dfa89a49fa6de80c8ef59"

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
