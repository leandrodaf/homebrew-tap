cask "3d-new-era-ai" do
  arch arm: "apple-silicon", intel: "intel"

  version "3.12.0"
  sha256 arm:   "d8bb6c014cae79bcf0e81abdb6b2893ebfe5c3120e641c53d4578734c5211653",
         intel: "09f08825814215cefd53bac5056211cd6b6376a4baefbb38b55d7f5206bdf89b"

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
