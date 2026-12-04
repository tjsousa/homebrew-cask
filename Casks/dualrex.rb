cask "dualrex" do
  version "0.1.1"
  sha256 "ccf62c517e8ee8b11e2545e1a07831cb97365c8698698378b6ca346e5a1d763a"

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
    DualRex is in beta and not notarized by Apple yet. Open it once; macOS blocks it, so
    click Done. Then in System Settings → Privacy & Security, scroll to Security and click
    "Open Anyway". Allow DualRex under Accessibility. Updates may need Accessibility again.
  EOS

  zap trash: [
    "~/Library/Caches/com.tjsousa.dualrex",
    "~/Library/Preferences/com.tjsousa.dualrex.plist",
    "~/Library/Saved Application State/com.tjsousa.dualrex.savedState",
  ]
end
