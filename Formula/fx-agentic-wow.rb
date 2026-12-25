class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.4/fx-agentic-wow-0.1.4.tar.gz"
  sha256 "65d1453e273fc1d3ee6565c20e6e3ca621520fe9c83f3dd10182622c009d80d8"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.4\n", (share/"fx-agentic-wow/VERSION").read
  end
end
