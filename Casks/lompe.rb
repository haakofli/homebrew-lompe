cask "lompe" do
  version "0.6.0"
  sha256 "060999954f9951c03cd9cd114f111f8cd49918187ae87024544a5e5ccc20ece7"

  url "https://lompe.app/download/#{version}/Lompe_#{version}_aarch64.dmg"
  name "Lompe"
  desc "Desktop app for building games by describing them"
  homepage "https://lompe.app/download"

  # Lompe installs its own updates, so brew upgrade leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Lompe.app"

  # Ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lompe.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/app.lompe",
    "~/Library/Caches/app.lompe",
    "~/Library/Preferences/app.lompe.plist",
    "~/Library/WebKit/app.lompe",
  ]
end
