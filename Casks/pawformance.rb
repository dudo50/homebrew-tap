cask "pawformance" do
  version "1.4.0"
  sha256 "d781107100c8fe884f0bd43657988fb8c98d17dfc20fb32012fa1e970c2a628c"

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
