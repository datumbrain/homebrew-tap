cask "docko" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.3.261214"
  sha256 arm:   "c1018119388e7bd0b3b44d8079dcdaa92625bfd64b6d7dce18092c7edc739a9a",
         intel: "73e31489cc3c1fa84253f8d79188d8ff5cf04bd433bc1e937fe05606bafa0cbd"

  url "https://github.com/datumbrain/docko/releases/download/v#{version}/docko-v#{version}-#{arch}.dmg"
  name "docko"
  desc "Small, quiet Docker manager"
  homepage "https://github.com/datumbrain/docko"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "docko.app"

  uninstall quit: "com.datumbrain.docko"

  zap trash: [
    "~/Library/Caches/com.datumbrain.docko",
    "~/Library/Preferences/com.datumbrain.docko.plist",
    "~/Library/WebKit/com.datumbrain.docko",
  ]
end
