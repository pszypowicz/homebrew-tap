cask "bright-sync" do
  version "1.1.0"
  sha256 "23ab814b25c7b27ab1c893e555fb323086c81839b089921d15593b0ee0b34c48"

  url "https://github.com/pszypowicz/BrightSync/releases/download/v#{version}/BrightSync-#{version}.zip"
  name "BrightSync"
  desc "Mirror built-in display brightness to external displays over DDC/CI"
  homepage "https://github.com/pszypowicz/BrightSync"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "BrightSync.app"
  # The app's own executable doubles as the `brightsync` CLI (--list,
  # --set-external, ...). Homebrew symlinks it onto PATH and removes it on
  # uninstall.
  binary "#{appdir}/BrightSync.app/Contents/MacOS/BrightSync", target: "brightsync"

  uninstall quit:       "cz.szypowi.brightsync",
            login_item: "BrightSync"

  zap trash: [
    "~/.config/brightsync",
    "~/Library/Preferences/cz.szypowi.brightsync.plist",
  ]
end
