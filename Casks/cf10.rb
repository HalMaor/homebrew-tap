cask "cf10" do
  version "3.1.6"

  on_macos do
    on_arm do
      sha256 "084684b6f538f2ee1e224bfdbd668e36cf09c6bfe0073b042b18f8064b416082"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/download/#{version}/darwin-arm64"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-agent"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-mcp"
    end
  end

  on_linux do
    on_intel do
      sha256 "26ce11cbf1a058780bf9f51d9fb13aa5402080f73ead9fc3c613cc6753a91a00"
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
    CF10-TERMS-EULA-1.2 at https://coreforge10.com/terms/ (human interactive consent required;
    automated AI agents cannot accept the EULA on a human user's behalf).

    1. Start and activate a 14-day (336-hour) no-card full-GPU trial in 1 step:
         cf10 ui
       (or in an interactive terminal: cf10 trial)
    2. Verify Ed25519 BinarySeal integrity:
         cf10 verify-seal --require-compiled

    Linux OCR note: install system tesseract (>= 4.1.1) for scanned-document PDF OCR.
  EOS
end
