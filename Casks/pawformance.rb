cask "pawformance" do
  version "1.6.0"
  sha256 "02112f04308ade185b839ed17ac432b4a2e7b6fb8689d4391f329dbe0d416198"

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
