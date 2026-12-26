cask "cf10" do
  version "3.2.0"

  on_macos do
    on_arm do
      sha256 "93a84cddb5310ed4aa330def5c4a9bc71d7d21b0ce00707c2b30799a5aed3811"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/download/#{version}/darwin-arm64"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-agent"
      binary "coreforge-cf10-#{version}-darwin-arm64/cf10-mcp"
    end
  end

  on_linux do
    on_intel do
      sha256 "ecc0d2092ee02f50f6c460d7962f24f0bf83314234dbeed35f5e65edeab0d92d"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/download/#{version}/linux-x86_64"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10-agent"
      binary "coreforge-cf10-#{version}-linux-x86_64/cf10-mcp"
    end
  end

  name "CoreForge 10"
  desc "Local multi-core CPU SIMD and GPU compute, spatial/vector, SQLite/D1, and 2-tool MCP engine"
  homepage "https://coreforge10.com/"

  caveats <<~EOS
    CoreForge 10 (CF-10 v#{version}) is proprietary compiled software governed by
    CF10-TERMS-EULA-1.3 at https://coreforge10.com/terms/ ($0.00 14-day full-GPU free trial,
    no card or auto-renewal; set CF10_NO_AUTO_TRIAL=1 to opt out or run cf10 trial --revoke).

    1. Open the local control console (or let your AI agent activate on first batch call):
         cf10 ui
       (or in a terminal / SSH session: cf10 trial)
    2. Verify Ed25519 BinarySeal integrity:
         cf10 verify-seal --require-compiled
  EOS
end
