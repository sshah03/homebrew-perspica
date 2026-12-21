class Perspica < Formula
  desc "Review code changes by what they do, and learn the concepts behind them"
  homepage "https://github.com/sshah03/perspica"
  license "MIT"

  bottle do
    root_url "https://github.com/sshah03/homebrew-perspica/releases/download/perspica-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "848d6a8a997e9bcea109578f28e40da03e23bc483e0f8ee16ed3efa8cb110a0e"
    sha256 cellar: :any_skip_relocation, sequoia:       "348e78bd8613a47b01c038bc98168b80a218dce7595faa246f26f8c049d9a6b2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7f6c2ce3b3941d77c3a847d448e8f7e1403913bc2c141f6c1d671eda28752245"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "974d8bc33688f4167d376364977fb97ac9b51a2909788cb9f942299266b1b91b"
  end

  on_macos do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.7.0/perspica-aarch64-apple-darwin.tar.gz"
      sha256 "f0c64be6eb0c13cf855edee1d91c8290bf8b5e7492a1227789c9f7455052f4b8"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.7.0/perspica-x86_64-apple-darwin.tar.gz"
      sha256 "5fc4468840ca470324a0f83ff0f53cee560bbf66c01c79f272de3f99d8779a1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.7.0/perspica-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a50469c6f3f31dadc66b38718a11f037513314244a4d7d3c6ab0277fa43a935e"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.7.0/perspica-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a952a034aae2c3d8eb44b3456d3a7f900cbe09238e8f1bafcb71e39f6f8cf77b"
    end
  end

  def install
    bin.install "perspica"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/perspica --version")
  end
end
