cask "vtc" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.0"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/versatile-sh/vtc/releases/download/v#{version}/vtc_#{version}_darwin_#{arch}.tar.gz"
  name "vtc"
  desc "Versatile Test Coordinator: plans, runs and proves the tests of a project"
  homepage "https://github.com/versatile-sh/vtc"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "vtc"
  binary "vtc", target: "shinsoku"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/vtc"],
                   must_succeed: false
  end
end
