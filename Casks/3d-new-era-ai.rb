cask "3d-new-era-ai" do
  arch arm: "apple-silicon", intel: "intel"

  version "3.12.1"
  sha256 arm:   "d5b1e92bda48048a459bbb77525d0fda201c0dca2ad6a9d9142a3e6b00f72c4c",
         intel: "60936ce18e414c60d33b31c94dc227f402f1019648c33f6443ca41dc3bca3077"

  url "https://github.com/3dneweraai/3d-new-era-ai/releases/download/v#{version}/newera-macos-#{arch}.zip"
  name "3D New Era AI"
  desc "Open-source home design editor with a built-in MCP server for AI agents"
  homepage "https://3dneweraai.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "3D New Era AI.app"
  binary "#{appdir}/3D New Era AI.app/Contents/MacOS/newera"

  zap trash: [
    "~/.cache/3d-new-era-ai",
    "~/Library/Application Support/3d-new-era-ai",
  ]

  caveats <<~EOS
    The app is not notarized by Apple. If macOS refuses to open it the first time:
      xattr -dr com.apple.quarantine "#{appdir}/3D New Era AI.app"

    Connect your AI: https://github.com/3dneweraai/3d-new-era-ai#connect-your-ai
  EOS
end
