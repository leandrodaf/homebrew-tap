cask "3d-new-era-ai" do
  arch arm: "apple-silicon", intel: "intel"

  version "3.13.0"
  sha256 arm:   "a8f5ac182d4f1714268c364e6e75f2612181d4829b67a45c7f8b8f759019d17b",
         intel: "862a59caf33bbf29e12f4671fedbe4a9e7ac46eda9fd23c7a5446ddcfd52b3f1"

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
