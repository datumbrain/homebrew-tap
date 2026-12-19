class Keyprobe < Formula
  desc "Check whether LLM API keys work, have credit, and which models they reach"
  homepage "https://datumbrain.github.io/keyprobe/"
  version "1.0.7.261219"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-arm64.tar.gz"
      sha256 "b710d7a2dd65728090f3c33f0d904a3adcb2d1e86138b21d4b89acd7bc9e9d46"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-darwin-amd64.tar.gz"
      sha256 "db4844c81bb43275c01fbc83392658f420ba5f76798b3f46efbba7c090884c7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-arm64.tar.gz"
      sha256 "79531767d71694dfdb74f76d40b4e572c5f9f64636334cbe628fd77260b4df58"
    end
    on_intel do
      url "https://github.com/datumbrain/keyprobe/releases/download/v#{version}/keyprobe-v#{version}-linux-amd64.tar.gz"
      sha256 "ba53a7efa527b28dc246c012752f3af87ed6d56c99d133c71b43dae3c0922134"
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
