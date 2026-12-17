class Keyprobe < Formula
  desc "Check whether LLM API keys work, have credit, and which models they reach"
  homepage "https://datumbrain.github.io/keyprobe/"
  version "1.0.4.261217"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-arm64.tar.gz"
      sha256 "4a3caea79535a391b98f37e282ae3b8cbb2504eb73e93660ab9f2cbc57fc7e6a"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-amd64.tar.gz"
      sha256 "59478f2bad17fd129fceadfcae00b5ad1d76592edcb7c806dbc2ca5acf1845a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-arm64.tar.gz"
      sha256 "55ecac54f63301bd467e0840362de1c47cf72cdd9384fea73bbd0e5cdab2675d"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-amd64.tar.gz"
      sha256 "2d2fb909bc4b03d03edca90314aa0f5a583e809ea447d81d0746c90177960834"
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
