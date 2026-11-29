cask "raydo" do
  version "2.9.22"
  sha256 "251b7d0bd4a63654ebb1ca74f89befa4ec85d691514707ef7ec78376f47256de"

  url "https://down.raydo.ai/desktop/install/#{version}/Raydo_#{version}_arm64.dmg"
  name "Raydo"
  desc "Desktop AI operations workspace"
  homepage "https://raydo.ai/"

  livecheck do
    url "https://down.raydo.ai/desktop/install/latest-macos.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Raydo.app"

  zap trash: [
    "~/.Raydo",
    "~/Library/Application Support/Raydo",
    "~/Library/Caches/Raydo",
    "~/Library/Logs/Raydo",
  ]
end
