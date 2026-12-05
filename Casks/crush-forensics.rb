cask "crush-forensics" do
  arch arm: "arm", intel: "intel"

  version "0.27.0"
  sha256 arm:   "93148956b905b5cb64864a7fb7655e2cab997d04a8cf5fc03167da6754af49ce",
         intel: "1efb785698e7f50bdb3ac757c36b2fa9de5df439133822c84d0593d26c328445"

  url "https://github.com/kalink0/crush-forensics/releases/download/v#{version}/crush-macos-#{arch}-v#{version}.zip"
  name "Crush"
  desc "Open source digital forensic workbench"
  homepage "https://github.com/kalink0/crush-forensics"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "crush.app", target: "Crush.app"
end
