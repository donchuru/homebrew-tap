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

  bottle do
    root_url "https://github.com/donchuru/homebrew-tap/releases/download/ledgers-1.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "259b5d23f030c07f052f8b512cc00cded7d3702a83476de39fe1674e22a15fb7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cd86932996f59894d8fb449fcaf13e3051e1aa4e4883c4e38adccab4d552e82a"
    sha256 cellar: :any,                 x86_64_linux:  "69b4d4824ebb4f8ad0c7c7afa2897bec7be23f9681146955abf0c50181b7442e"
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
