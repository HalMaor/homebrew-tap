cask "codeforge10" do
  version "1.1.0"

  on_macos do
    on_arm do
      sha256 "7c928581368ae05892548cfe2b41ba25c0d3b2f86d9d01c2be8f4ebe46ce2974"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/codeforge-download/#{version}/darwin-arm64",
          verified: "codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/"
      binary "codeforge-#{version}-darwin-arm64/codeforge"
    end
  end

  on_linux do
    on_intel do
      sha256 "fd486adc79cdb2e5c768cb215c1f4cf55c4ed8d94129fba03fd6e1ddeff7e6e1"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/codeforge-download/#{version}/linux-x86_64",
          verified: "codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/"
      binary "codeforge-#{version}-linux-x86_64/codeforge"
    end
  end

  name "CodeForge 10"
  desc "Guided local software development studio with planning, testing, previews, and CoreForge 10 pairing"
  homepage "https://coreforge10.com/codeforge/"

  caveats <<~EOS
    CodeForge 10 (v#{version}) is proprietary compiled software governed by
    CF10-TERMS-EULA-1.3 and CODEFORGE-10-SUPPLEMENT-1.0 at https://coreforge10.com/terms/
    ($0.00 14-day unified CoreForge 10 + CodeForge 10 free trial, no card or auto-renewal;
    set CF10_NO_AUTO_TRIAL=1 to opt out).

    1. Launch the guided local software studio:
         codeforge ui
    2. Verify Ed25519 BinarySeal integrity:
         codeforge verify-seal --require-compiled
  EOS
end
