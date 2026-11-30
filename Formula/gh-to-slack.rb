class GhToSlack < Formula
  desc "Format and paste GitHub CLI output into Slack with rich links"
  homepage "https://github.com/jsheffie/gh-to-slack"
  url "https://github.com/jsheffie/gh-to-slack/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "9ca1a13027b0eaaa09985f0efe2b8459f88d4ceb435605fb477a4c7f15e0fe1d"
  license "MIT"

  depends_on "gh"
  depends_on "jq"

  def install
    bin.install "scripts/gh-clippy.sh" => "gh-clippy"
    bin.install "scripts/gh-syms.sh" => "gh-syms"
    (share/"gh-to-slack/icons").install Dir["icons/*.png"]
  end

  test do
    system bin/"gh-clippy", "--help"
  end
end
