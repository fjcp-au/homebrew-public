class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.6/fx-agentic-wow-0.1.6.tar.gz"
  sha256 "1a7a32a73554191e4179831a17285bf12f7dae19fa02508ce47efc5d3609f631"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.6\n", (share/"fx-agentic-wow/VERSION").read
  end
end
