class Perspica < Formula
  desc "Review code changes by what they do, and learn the concepts behind them"
  homepage "https://github.com/sshah03/perspica"
  license "MIT"

  bottle do
    root_url "https://github.com/sshah03/homebrew-perspica/releases/download/perspica-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1cad8fe3f5aa68913fdd2ed44138f982bdccf79137be896cd06667fc23ffa848"
    sha256 cellar: :any_skip_relocation, sequoia:       "e260d2fbbb66d3e7b424695e575c276ed26777ff103ef95578404ce203311052"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "93c5a960e05d7341459e82bc1f1764451843f353162445477fd8add47eab7d54"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f2772696a1787fcb387be2b98a776769c8d3d9654f0f961d4fb4d9429fac6c8d"
  end

  on_macos do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.0/perspica-aarch64-apple-darwin.tar.gz"
      sha256 "aa3c72be1fabe9f7e1210a568c50f755df5adf9486e3623914a9646d9d0f4b17"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.0/perspica-x86_64-apple-darwin.tar.gz"
      sha256 "a99015803841d68a64fafec2fb285ea3f8f2b716236c61bfec965abb232a1247"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.0/perspica-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a083624c73e4a6869f79311f7172e99123eb7abdac770f675f26ccd64f2d7c1d"
    end
    on_intel do
      url "https://github.com/sshah03/perspica/releases/download/v0.6.0/perspica-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "192293307aaab8640d227b25287b643d4f78d08d5b9aa1f9adcd81afc8e99ce5"
    end
  end

  def install
    bin.install "perspica"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/perspica --version")
  end
end
