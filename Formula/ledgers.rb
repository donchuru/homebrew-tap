class Ledgers < Formula
  desc "Plain-text journals you write and search from the terminal"
  homepage "https://github.com/donchuru/ledgers"
  url "https://github.com/donchuru/ledgers/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "9a6dbbe1a38df09f55ef20e88f76b1e89936163348ede73ad5903a0f67faf5cc"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/donchuru/homebrew-tap/releases/download/ledgers-1.0.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "42fb4602a55e81f4093bff067bd341cc9480d73cc8997725a09d541a9d09e607"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ceed6a37f8cf6ce87b287dd365bed701665e7b5af4ab648d2cd0b3bb1c378120"
  end

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args, "./ledgers_mac/ledgers"
  end

  test do
    assert_match "ledgers write", shell_output("#{bin}/ledgers --help")
    assert_match "run `ledgers config` first", shell_output("#{bin}/ledgers 2>&1", 1)
  end
end
