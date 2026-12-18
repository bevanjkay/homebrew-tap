cask "squirrelscan" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.0.199"
  sha256 arm:          "d2b1da3d199bc2e2b79d75d97ed28ec60360e7966606f26185d9d9e37a16f05b",
         intel:        "ea24e602c6bd09a4b7c9b43e090936d64aac1c18264b966ce5b5f965503afa00",
         arm64_linux:  "9f9bd7dad8100d116bf4ed5684ee924c92a285391bba9db45c594eb87df58df1",
         x86_64_linux: "457243be2a41e28f733b69a3a4f0880bc5ae8cc104ed57b9989954521cd519d0"

  url "https://github.com/squirrelscan/squirrelscan/releases/download/v#{version}/squirrel-#{version}-#{os}-#{arch}"
  name "SquirrelScan"
  desc "Website scanning tool"
  homepage "https://squirrelscan.com/"

  livecheck do
    url "https://squirrelscan.com/download"
    regex(/href=.*?squirrel[._-]v?(\d+(?:\.\d+)+)-#{os}-#{arch}/i)
    throttle days: 3
  end

  binary "squirrel-#{version}-#{os}-#{arch}", target: "squirrel"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/squirrel-{{version}}-darwin-{{arch}}"],
          must_succeed: false
    end
  end

  zap trash: "~/.squirrel"
end
