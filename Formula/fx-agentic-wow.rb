class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v1.0.0/fx-agentic-wow-1.0.0.tar.gz"
  sha256 "cd3723b248844b4ac67fff8ad27fc0187159e112d699821fb65953f342a97808"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "1.0.0\n", (share/"fx-agentic-wow/VERSION").read
  end
end
