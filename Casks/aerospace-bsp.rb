cask "aerospace-bsp" do
  # Versioning scheme: <upstream-anchor>-bsp.<N>. <anchor> is the upstream
  # release tag the fork is rebased onto; <N> is the tap release counter, bumped
  # on every published artifact. Homebrew compares "bsp.5 > bsp.4" correctly so
  # users get upgrades on `brew upgrade`. No livecheck because fork releases
  # ship at the author's discretion - auto-tracking would silently move
  # testers onto untested binaries.
  version "0.22.1-bsp.1"
  sha256 "d19ea25e045440ecf74030b42d3647ca8a3fdf9559e2842d2d483293d802ac82"

  url "https://github.com/pszypowicz/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace (BSP fork)"
  desc "Aerospace fork: BSP normalization feature"
  homepage "https://github.com/pszypowicz/AeroSpace"

  conflicts_with cask: "nikitabobko/tap/aerospace"
  depends_on macos: :sonoma

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/zsh/_aerospace",
         target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v#{version}/shell-completion/bash/aerospace",
         target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/fish/aerospace.fish",
         target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"

  Dir["#{staged_path}/AeroSpace-v#{version}/manpage/*"].each { |man| manpage man }

  uninstall quit:       "bobko.aerospace",
            login_item: "AeroSpace"

  zap trash: [
    "~/.config/aerospace",
    "~/Library/Caches/bobko.aerospace",
    "~/Library/Logs/AeroSpace",
  ]
end
