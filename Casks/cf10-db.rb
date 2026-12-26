cask "cf10-db" do
  version "1.0.2"

  on_macos do
    on_arm do
      sha256 "a8c2082d564f3b88eceb3d3113a5f559d51d5618c549c66ad7a05d2910977fcb"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/db-download/#{version}/darwin-arm64",
          verified: "codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/"
      binary "coreforge-cf10-db-#{version}-darwin-arm64/cf10-db"
      binary "coreforge-cf10-db-#{version}-darwin-arm64/cf10-db-agent"
    end
  end

  on_linux do
    on_intel do
      sha256 "cc125a49cb9aef6ce268d71d5865d52fae19d96733de9e508d1c7ef71e0722da"
      url "https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/v1/db-download/#{version}/linux-x86_64",
          verified: "codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/"
      binary "coreforge-cf10-db-#{version}-linux-x86_64/cf10-db"
      binary "coreforge-cf10-db-#{version}-linux-x86_64/cf10-db-agent"
    end
  end

  name "CF-10 DB-Stream"
  desc "Local database stream compiler for Cloudflare D1, R2 and PostgreSQL"
  homepage "https://coreforge10.com/db-stream/"

  caveats <<~EOS
    CF-10 DB-Stream (v#{version}) is proprietary compiled software governed by
    CF10-TERMS-EULA-1.3 at https://coreforge10.com/terms/ ($0.00 14-day free trial,
    no card or auto-renewal; set CF10_NO_AUTO_TRIAL=1 to opt out or run cf10-db trial --revoke).

    1. Open the branded 6-card local control console (trial, email login, 1-click AI agent setup):
         cf10-db ui
       (or in a terminal / SSH session: cf10-db trial)
    2. Machines with an active CoreForge 10 desktop license or trial unlock DB-Stream automatically:
         cf10-db license-status
    3. Export the companion Cloudflare Worker / Node runtime reader + license:
         cf10-db export-reader --out ./reader.mjs
  EOS
end
