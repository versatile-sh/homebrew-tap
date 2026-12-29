class Setsuzoku < Formula
  desc "Calls the AI tool that a benchmark has proven, and otherwise changes nothing"
  homepage "https://github.com/versatile-sh/setsuzoku"
  version "0.3.1"
  license "MIT"

  on_intel do
    url "https://github.com/versatile-sh/setsuzoku/releases/download/v0.3.1/setsuzoku-linux-x86_64.tar.gz"
    sha256 "39b64ca653fcbd6679b4c7c001cc6964c8612fa5123f62f8ba4955f63f5798d3"
  end
  on_arm do
    url "https://github.com/versatile-sh/setsuzoku/releases/download/v0.3.1/setsuzoku-linux-aarch64.tar.gz"
    sha256 "18baf7f8615651b8b9ddfd70fa985ac5d66c4bce2ae14f9a8223fbfbfcc4e556"
  end

  depends_on :linux

  def install
    bin.install "setsuzoku"
    pkgshare.install "units", "table.tsv", "start.tsv", "LIBRARIES.txt"
  end

  def caveats
    <<~TEXT
      One command shows what we recommend, asks, and sets it up:
        setsuzoku start
      To take it away, with the hooks of Claude Code if you ran `setsuzoku setup`:
        setsuzoku removal --yes; brew uninstall setsuzoku
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/setsuzoku --version")
  end
end
