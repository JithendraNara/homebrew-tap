cask "prismtv" do
  version "1.0.5"
  sha256 "a8a8511da7a1cd2ace13e88bf1cb12e27604cfab876f1e37c0a8ee245b1fb294"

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
