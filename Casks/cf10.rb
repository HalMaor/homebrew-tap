cask "cf10" do
  version "3.1.4"

  on_macos do
    on_arm do
      sha256 "6b3d1314f98a84e6dea464c37260f0c116388a4a672247911a670f502edd7c27"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/download/#{version}/darwin-arm64"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-agent"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-mcp"
    end
  end

  on_linux do
    on_intel do
      sha256 "56456a230776145a747dcd30101428e7a15348f7d1f287566d17228086b13bd2"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/download/#{version}/linux-x86_64"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10-agent"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10-mcp"
    end
  end

  name "CoreForge 10"
  desc "Local multi-core CPU and GPU data, OCR, SQLite, and 2-tool MCP engine"
  homepage "https://coreforge10.com/"

  caveats <<~EOS
    CoreForge 10 (CF-10 v#{version}) is proprietary compiled software governed by
    CF10-TERMS-EULA-1.2 at https://coreforge10.com/terms/ (human web consent required;
    automated AI agents cannot accept the EULA on a human user's behalf).

    1. Start a 14-day (336-hour from first activation) no-card full-GPU trial:
         https://coreforge10.com/#trial?ref=homebrew&ch=pkg
    2. Activate via CLI or open the 127.0.0.1 1-screen browser setup wizard:
         cf10 activate --license-key <YOUR_KEY>
         cf10 ui
    3. Verify Ed25519 BinarySeal integrity:
         cf10 verify-seal --require-compiled

    Linux OCR note: install system tesseract (>= 4.1.1) for scanned-document and image OCR.
  EOS
end
