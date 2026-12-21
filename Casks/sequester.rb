cask "sequester" do
  version "1.0.0"
  sha256 "61db4e4fb4d19692d1ff86ef63bd4b71eabf57aaebf9ed800155409045953ca7"

  url "https://github.com/pszypowicz/sequester/releases/download/v#{version}/Sequester.zip"
  name "Sequester"
  desc "Secure Enclave SSH agent"
  homepage "https://github.com/pszypowicz/sequester"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Sequester.app"
  binary "#{appdir}/Sequester.app/Contents/MacOS/sequester-cli", target: "sequester"

  uninstall quit:       "cz.szypowi.sequester",
            login_item: "Sequester"

  zap trash: "~/Library/Containers/cz.szypowi.sequester"
end
