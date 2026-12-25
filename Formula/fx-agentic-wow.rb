class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.7/fx-agentic-wow-0.1.7.tar.gz"
  sha256 "5981e2ffdb22fe99980688afa990cbfeff0f70ad6f64d7292a11e86cb1f7ed31"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.7\n", (share/"fx-agentic-wow/VERSION").read
  end
end
