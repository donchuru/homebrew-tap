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
