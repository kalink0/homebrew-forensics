cask "crush-forensics" do
  arch arm: "arm", intel: "intel"

  version "2027.1.0"
  sha256 arm:   "5acefdc0211d7b75014d422c020d81b5156191017bff0537264a251c3000e673",
         intel: "4f435157655019da4a22d7831589d7ec3420bd22fe8de621142ac8baf881ff18"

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
