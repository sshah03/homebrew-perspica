class Perspica < Formula
  desc "Review code changes by what they do, and learn the concepts behind them"
  homepage "https://github.com/sshah03/perspica"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.1/perspica-aarch64-apple-darwin.tar.gz"
      sha256 "eb8d7b84719d2192c05f1de20534d7695347086abefd96b5506410e79bf7732e"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.1/perspica-x86_64-apple-darwin.tar.gz"
      sha256 "d02f6940763c16791cb437c640be635b22f45de01a8cc609ca137756a2a08696"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.1/perspica-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "618e648567db26832dfc6d7e1908abbe0695f154345f6bfe6ecd9dc614654b14"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.1/perspica-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ef1462f20a541d3f92655c27f41aa272203f4547a855bbbce3d98b8552474f0"
    end
  end

  def install
    bin.install "perspica"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/perspica --version")
  end
end
