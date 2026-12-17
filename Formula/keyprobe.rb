class Keyprobe < Formula
  desc "Check whether LLM API keys work, have credit, and which models they reach"
  homepage "https://datumbrain.github.io/keyprobe/"
  version "1.0.6.261218"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-arm64.tar.gz"
      sha256 "0a79d06bc7762f60c728e7f4a154383ed7a7db5339f99e7595c73a0c0bb86243"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-amd64.tar.gz"
      sha256 "e4cae6d2302eb5023917f0b1d8b0a7cc2a8cce8214e91cb861eeedab66cd870f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-arm64.tar.gz"
      sha256 "d46bc31b138e26de10c94b3e4f7762ee919b44d3cd82df313ed9cded5f91120d"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-amd64.tar.gz"
      sha256 "c1a5d2b1aa74fe28ad5b69f851ef91c0f09ed5abbc250a1cf37d85f320528b75"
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
