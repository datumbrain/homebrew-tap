cask "docko" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2.261211"
  sha256 arm:   "eb77dee90de4fd73824e2d4d22870277f6216d5b37d1518795e63cbafe827e49",
         intel: "ba7a88a8e4e6f79d1e7e067187127ee0592c1a5119e8652a34f8bf8f0ab219ac"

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
