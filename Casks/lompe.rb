cask "lompe" do
  version "1.1.0"
  sha256 "7e6ea78119a12c8d4ec5741c7a3c8d811d0e13d961bc7b11098d6d9c0674b8bc"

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
