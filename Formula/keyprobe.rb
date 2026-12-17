class Keyprobe < Formula
  desc "Check whether LLM API keys work, have credit, and which models they reach"
  homepage "https://datumbrain.github.io/keyprobe/"
  version "1.0.5.261217"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-arm64.tar.gz"
      sha256 "6f49b74118da6a3e8dda4fb94badb71d94bfa1d21e4455ea456fdeddc5dc13a7"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-amd64.tar.gz"
      sha256 "305030918bde173d5ab744d12479244fffc0350e1a6bb26993a8a6c2c8ba04b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-arm64.tar.gz"
      sha256 "6c8ba6fa6dd73de1b0bb4df5f6cd1d9663243fa533d198c6e0c6449c3c3bafe5"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-amd64.tar.gz"
      sha256 "0ab5a8fe207ce3c004758fa8ce1e9e1d6bef289cd2c5b6507d2e4ca28c5ccd03"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "keyprobe"
  end

  test do
    assert_match "keyprobe v#{version}", shell_output("#{bin}/keyprobe --version")
  end
end
