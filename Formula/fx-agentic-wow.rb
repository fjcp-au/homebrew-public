class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.0/fx-agentic-wow-0.1.0.tar.gz"
  sha256 "b661ae708e0daa744987364548778ba4654c454417a05aa683fcc89bf78d39da"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.0\n", (share/"fx-agentic-wow/VERSION").read
  end
end
