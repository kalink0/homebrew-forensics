class PeachForensics < Formula
  desc "Open source DFIR log workbench"
  homepage "https://github.com/kalink0/peach-forensics"
  url "https://github.com/kalink0/peach-forensics/releases/download/v2027.1.0/peach-macos-v2027.1.0.tar.gz"
  sha256 "8f2c4ff1d9b8f829fa326ffd856821d9107d5ed357da1ee2afc0b61c36528423"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "peach"
  end

  test do
    system "#{bin}/peach", "--version"
  end
end
