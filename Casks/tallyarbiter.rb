cask "tallyarbiter" do
  arch arm: "arm64", intel: "x64"

  version "3.3.1"
  sha256 arm:   "671552e58fb9a4d6cf114e0ec45e5639766c5eb19d819ec50959632cb79e4736",
         intel: "03d64e64321581ef350bca40d2452ebf6dbd246d7c611d1e571faf9543995937"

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
