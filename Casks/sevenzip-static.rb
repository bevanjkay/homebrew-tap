cask "sevenzip-static" do
  arch arm: "mac", intel: "mac-x64"

  version "26.07"
  sha256 arm:   "c3278c141c50d4dbd3a6e884a88ef25802f1b64bdbdd49ee1525c180c58cf400",
         intel: "83490a0d33191e104116c885673b9f1174e78884e70d981dbdc513e027dac359"

  url "https://github.com/ip7z/7zip/releases/download/#{version}/7z#{version.no_dots}-#{arch}.tar.xz"
  name "7zip"
  desc "File archiver with a high compression ratio"
  homepage "https://7-zip.org/"

  livecheck do
    url "https://7-zip.org/download.html"
    regex(/>\s*Download\s+7-Zip\s+v?(\d+(?:\.\d+)+)\s+\([^)]+?\)/im)
  end

  depends_on :macos

  binary "7zz"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/7zz"], must_succeed: false
  end

  zap :not_required
end
