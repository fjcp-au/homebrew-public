class FxAgenticWow < Formula
  desc "Ways of working for the agents of the fx-agents suite"
  homepage "https://github.com/fjcp-au/fx-agentic-wow"
  url "https://github.com/fjcp-au/fx-agentic-wow/releases/download/v0.1.3/fx-agentic-wow-0.1.3.tar.gz"
  sha256 "2c5b968d140e64d8dd28df760af490a3af48ebe383001cf25dd843ea299b0411"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
    rm_r "bin"
    (share/"fx-agentic-wow").install Dir["*"]
  end

  test do
    assert_equal "0.1.3\n", (share/"fx-agentic-wow/VERSION").read
  end
end
