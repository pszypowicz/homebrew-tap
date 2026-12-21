cask "sequester" do
  version "1.0.1"
  sha256 "75048d85c59564a3ecea78ec4fb7f281782a0501f8d23fdff628932a0ecd8532"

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
