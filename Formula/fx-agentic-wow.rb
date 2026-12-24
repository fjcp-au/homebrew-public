class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.1/fx-agentic-wow-0.1.1.tar.gz"
  sha256 "0e18e957cb370745e8fcc5e54228bccfade0313fde839be96aa28abc7a3e09cf"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.1\n", (share/"fx-agentic-wow/VERSION").read
  end
end
