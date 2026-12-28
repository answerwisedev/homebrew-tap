cask "mailisle" do
  version "1.0.4"
  sha256 "4e945d04bd80ad1512721d9d283a36470c95e011474e1cca3840b972e7a0b5e6"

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
