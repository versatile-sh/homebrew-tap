class Setsuzoku < Formula
  desc "Calls the AI tool that a benchmark has proven, and otherwise changes nothing"
  homepage "https://github.com/versatile-sh/setsuzoku"
  version "0.3.0"
  license "MIT"

  on_intel do
    url "https://github.com/versatile-sh/setsuzoku/releases/download/v0.3.0/setsuzoku-linux-x86_64.tar.gz"
    sha256 "b5166600bec81ef7c40ee4d5a16670ca49865e34d3ddbdeff45e2b084166476c"
  end
  on_arm do
    url "https://github.com/versatile-sh/setsuzoku/releases/download/v0.3.0/setsuzoku-linux-aarch64.tar.gz"
    sha256 "626f2b0f42832809a764373e171e59c20366f36d86403388d935d05d731445a6"
  end

  depends_on :linux

  def install
    bin.install "setsuzoku"
    pkgshare.install "units", "table.tsv", "LIBRARIES.txt"
  end

  def caveats
    <<~TEXT
      The first tool and the table:
        setsuzoku unit add jq && setsuzoku table use
      To take it away, with the hooks of Claude Code if you ran `setsuzoku setup`:
        setsuzoku removal --yes; brew uninstall setsuzoku
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/setsuzoku --version")
  end
end
