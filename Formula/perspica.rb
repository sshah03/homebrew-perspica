class Perspica < Formula
  desc "Review code changes by what they do, and learn the concepts behind them"
  homepage "https://github.com/sshah03/perspica"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.8.0/perspica-aarch64-apple-darwin.tar.gz"
      sha256 "ace7d87639088340c9b957f259fc1941c68d513a899eae0a5063b38de956edd2"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.8.0/perspica-x86_64-apple-darwin.tar.gz"
      sha256 "7b661ff05ffc162eb5bde5550200f2b801fcfcb733a41ba808e018b58c73a93a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.8.0/perspica-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcf516bb9217ee6cec44588b4d802665776c6e19f2f923e8bf4059782644548b"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.8.0/perspica-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "381ca05677ae60ebc7c1dfb35a7a8c5c2fafa0401c87011099f701310284f42a"
    end
  end

  def install
    bin.install "perspica"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/perspica --version")
  end
end
