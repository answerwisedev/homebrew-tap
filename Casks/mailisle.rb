cask "mailisle" do
  version "1.0.0"
  sha256 "2f4e8928155e01cc389dcc447b53d28ec99c7245f9b0750b3b1ef62c67b8d278"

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
