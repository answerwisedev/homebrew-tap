cask "mailisle" do
  version "1.0.7"
  sha256 "5cd86b4f2b28a465d9967b6f1fec3c41f16a0bd6c84fe4e74a586eb4f66cd762"

  url "https://github.com/answerwisedev/MailIsle/releases/download/v#{version}/mailisle-macos.zip"
  name "MailIsle"
  desc "Open-source multi-account email client & self-hostable mail gateway"
  homepage "https://mailisle.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "MailIsle.app"

  zap trash: [
    "~/Library/Application Scripts/ac.answer.mailisle",
    "~/Library/Containers/ac.answer.mailisle",
    "~/Library/Preferences/ac.answer.mailisle.plist",
    "~/Library/Saved Application State/ac.answer.mailisle.savedState",
  ]
end
