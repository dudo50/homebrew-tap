cask "pawformance" do
  version "1.0.0"
  sha256 "f8b62ba3ef33ffe2e09de49ce19b80ee3ceaf0c09c55f84b792ec1ce8b904104"

  url "https://github.com/dudo50/pawformance/releases/download/v#{version}/Pawformance.dmg"
  name "Pawformance"
  desc "Menu bar pet that runs as fast as your CPU works"
  homepage "https://dudo50.github.io/pawformance/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Pawformance.app"

  uninstall quit: "io.github.dudo50.pawformance"

  zap trash: "~/Library/Preferences/io.github.dudo50.pawformance.plist"

  caveats <<~EOS
    Pawformance is not notarized yet. If macOS blocks the first launch, open
    System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
