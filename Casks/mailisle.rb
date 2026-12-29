cask "mailisle" do
  version "1.0.5"
  sha256 "b382b4d5214024e4ca60d9af17b1dc0a7ae317e7dc5c442bdd3a456da36c6529"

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
