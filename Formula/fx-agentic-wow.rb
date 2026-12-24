class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.2/fx-agentic-wow-0.1.2.tar.gz"
  sha256 "28dd9f1bed4e93132e3aaec6bdb499b277d4c182f869c9d5a6bc0ef8e7f89f47"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.2\n", (share/"fx-agentic-wow/VERSION").read
  end
end
