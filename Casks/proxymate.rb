cask "proxymate" do
  version "0.9.63"
  sha256 "27102c77e50d0b4a065d8e6dd082099501e285548c5ad350c1d2d6826b111c2e"

  url "https://github.com/fabriziosalmi/proxymate/releases/download/v#{version}/Proxymate-#{version}.dmg",
      verified: "github.com/fabriziosalmi/proxymate/"
  name "Proxymate"
  desc "Menu-bar proxy with WAF, TLS interception, and AI agent controls"
  homepage "https://fabriziosalmi.github.io/proxymate/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "proxymate.app"

  zap trash: [
    "~/.proxymate",
    "~/Library/Application Support/Proxymate",
    "~/Library/Caches/fabriziosalmi.proxymate",
    "~/Library/Caches/Proxymate",
    "~/Library/HTTPStorages/fabriziosalmi.proxymate",
    "~/Library/Preferences/fabriziosalmi.proxymate.plist",
    "~/Library/Saved Application State/fabriziosalmi.proxymate.savedState",
  ]

  caveats <<~EOS
    Proxymate can create a local Root CA for optional TLS interception.
    Its private key is stored AES-256 encrypted with a Keychain-bound
    passphrase, and the CA is trusted for your user only. Remove it in
    Privacy > TLS Interception before uninstalling, or by hand:

      security delete-certificate -c "Proxymate Root CA" \\
        ~/Library/Keychains/login.keychain-db

    Versions before 0.9.62 could add it to the System keychain:

      sudo security delete-certificate -c "Proxymate Root CA" \\
        /Library/Keychains/System.keychain

    See https://fabriziosalmi.github.io/proxymate/guide/security for
    the full security model.
  EOS
end
