cask "pawformance" do
  version "1.2.0"
  sha256 "00954e5859f9f70110325cdf7c0510e3fbb47728b1fe4d77c72d9e6570359026"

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
