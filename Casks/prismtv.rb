cask "prismtv" do
  version "1.0.3"
  sha256 "746f0905a1e94eb954d323ff7586bdc66a53c7fe58a9a31fb69be1d0ca2738b0"

  url "https://github.com/JithendraNara/PrismTV/releases/download/v#{version}/PrismTV-#{version}-arm64.dmg"
  name "PrismTV"
  desc "IPTV player with Liquid Glass UI and Metal neural upscaling"
  homepage "https://github.com/JithendraNara/PrismTV"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "PrismTV.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/PrismTV.app"]
  end

  zap trash: [
    "~/Library/Application Support/PrismTV",
    "~/Library/Caches/com.jithendranara.prismtv",
    "~/Library/Preferences/com.jithendranara.prismtv.plist",
  ]

  caveats <<~EOS
    PrismTV is ad-hoc signed (not notarized). This cask clears the quarantine
    attribute on /Applications/PrismTV.app after installation.
  EOS
end
