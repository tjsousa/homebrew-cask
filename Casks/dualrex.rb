cask "dualrex" do
  version "0.1.0"
  sha256 "1db64946760d2522502507435f2c4c382ac9cf14f1c819380eb526923ed1339b"

  url "https://github.com/tjsousa/dualrex/releases/download/v#{version}/DualRex-#{version}.zip"
  name "DualRex"
  desc "Map a game controller to keyboard shortcuts"
  homepage "https://github.com/tjsousa/dualrex"

  livecheck do
    url "https://tjsousa.github.io/dualrex/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "DualRex.app"

  uninstall quit: "com.tjsousa.dualrex"

  caveats <<~EOS
    DualRex is in beta and not notarized by Apple yet. On first launch macOS blocks it:
    open System Settings → Privacy & Security and click "Open Anyway". Then allow DualRex
    under Accessibility. Each update may need Accessibility allowed again.
  EOS

  zap trash: [
    "~/Library/Caches/com.tjsousa.dualrex",
    "~/Library/Preferences/com.tjsousa.dualrex.plist",
    "~/Library/Saved Application State/com.tjsousa.dualrex.savedState",
  ]
end
