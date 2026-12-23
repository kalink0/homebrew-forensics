cask "crush-forensics" do
  arch arm: "arm", intel: "intel"

  version "0.27.1"
  sha256 arm:   "c2c2ee1e7a39fa01ddbee3965257626269a8069a212f6e42a08acc069668e4fa",
         intel: "eaee3dd80e9df86194f9c40e538c98a75921384a42d3e045273846411d1d7122"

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
