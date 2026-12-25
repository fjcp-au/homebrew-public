class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.5/fx-agentic-wow-0.1.5.tar.gz"
  sha256 "01d40ebb350651d68d16f9d234a8f254a75a5a8f1cca11bdd0720ae340afe414"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.5\n", (share/"fx-agentic-wow/VERSION").read
  end
end
