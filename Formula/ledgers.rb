class Ledgers < Formula
  desc "Plain-text journals you write and search from the terminal"
  homepage "https://github.com/donchuru/ledgers"
  url "https://github.com/donchuru/ledgers/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "20fb4e6b74ad891b88caa1358beae27b8322e41e967a55a608c19ef74838fb80"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/ledgers"
  end

  test do
    assert_match "ledgers write", shell_output("#{bin}/ledgers --help")
    assert_match "run `ledgers config` first", shell_output("#{bin}/ledgers 2>&1", 1)
  end
end
