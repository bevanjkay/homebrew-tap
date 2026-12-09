cask "tallyarbiter" do
  arch arm: "arm64", intel: "x64"

  version "3.4.1"
  sha256 arm:   "5f61cc30fc2322ada45ae3b8274624f0a865a11a92dbd02f0f2088a2f27f7cf9",
         intel: "3456b3eb42e2c155dfba5e4aa5e821a9a285b4bef060026e119ae4cd346f1ba7"

  url "https://github.com/josephdadams/TallyArbiter/releases/download/v#{version}/tallyarbiter-v#{version}-mac-#{arch}.dmg"
  name "TallyArbiter"
  desc "Camera tally light system"
  homepage "https://www.tallyarbiter.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Tally Arbiter.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Tally Arbiter.app"], must_succeed: false
  end

  # The app cancels any quit request that doesn't come from its tray menu
  uninstall signal: [
    ["TERM", "dev.josephadams.tallyarbiter"],
    ["KILL", "dev.josephadams.tallyarbiter"],
  ]

  zap trash: [
    "~/Library/Application Support/tallyarbiter",
    "~/Library/Preferences/com.electron.tallyarbiter.plist",
    "~/Library/Preferences/TallyArbiter",
  ]
end
