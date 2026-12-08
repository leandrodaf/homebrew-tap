cask "3d-new-era-ai" do
  arch arm: "apple-silicon", intel: "intel"

  version "3.10.1"
  sha256 arm:   "025526a421f1906c9d5f7450b18a6c13ae8b632b05e255c9cf0ce1e8e95fc7a0",
         intel: "8def7a8ccdf2201568432cdf4356dc4f7a4ad0ec0f8b8f3b54a74776a65f40c8"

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
