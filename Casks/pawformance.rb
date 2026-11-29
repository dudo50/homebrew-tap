cask "pawformance" do
  version "1.3.0"
  sha256 "62b4a86810d951e51e1ff2201248cc07fcac90dd4827e645b1f0d2fe123af4e2"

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
