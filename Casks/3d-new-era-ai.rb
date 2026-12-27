cask "3d-new-era-ai" do
  arch arm: "apple-silicon", intel: "intel"

  version "3.13.3"
  sha256 arm:   "62e63b959a24263e7d54d3f13ef126a6df5a7fdf80bdc2a1c38745496a173450",
         intel: "a5841c884f11a020319921b89c3c1300de2f248c03f44c03a04fe3c2d85e2873"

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
