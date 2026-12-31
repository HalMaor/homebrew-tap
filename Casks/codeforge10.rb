cask "codeforge10" do
  version "1.1.0"

  on_macos do
    on_arm do
      sha256 "7c928581368ae05892548cfe2b41ba25c0d3b2f86d9d01c2be8f4ebe46ce2974"
      url "https://coreforge10.com/downloads/codeforge-#{version}-darwin-arm64.tar.gz"
      app "CodeForge 10.app"
      binary "codeforge-#{version}-darwin-arm64/codeforge"
    end
  end

  on_linux do
    on_intel do
      sha256 "fd486adc79cdb2e5c768cb215c1f4cf55c4ed8d94129fba03fd6e1ddeff7e6e1"
      url "https://coreforge10.com/downloads/codeforge-#{version}-linux-x86_64.tar.gz"
      binary "codeforge-#{version}-linux-x86_64/codeforge"
    end
  end

  name "CodeForge 10"
  desc "Plug-and-play AI software production studio with bundled CoreForge 10 engine"
  homepage "https://codeforge10.com/"

  depends_on cask: "HalMaor/tap/cf10"

  preflight do
    next unless OS.mac?

    app_dir = staged_path/"CodeForge 10.app/Contents"
    FileUtils.mkdir_p(app_dir/"MacOS")
    File.write(app_dir/"Info.plist", <<~PLIST)
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleDisplayName</key><string>CodeForge 10</string>
        <key>CFBundleName</key><string>CodeForge 10</string>
        <key>CFBundleIdentifier</key><string>com.coreforge10.codeforge10</string>
        <key>CFBundleVersion</key><string>#{version}</string>
        <key>CFBundleShortVersionString</key><string>#{version}</string>
        <key>CFBundleExecutable</key><string>CodeForge10Launcher</string>
        <key>CFBundlePackageType</key><string>APPL</string>
      </dict>
      </plist>
    PLIST
    launcher = app_dir/"MacOS/CodeForge10Launcher"
    File.write(launcher, <<~SH)
      #!/bin/sh
      export PATH="#{HOMEBREW_PREFIX}/bin:${HOME}/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin"
      if curl -fsS "http://127.0.0.1:8765/" >/dev/null 2>&1; then
        open "http://127.0.0.1:8765/"
        exit 0
      fi
      exec "#{HOMEBREW_PREFIX}/bin/codeforge" ui
    SH
    FileUtils.chmod(0755, launcher)
  end

  postflight do
    next if ENV["CF10_NO_AUTO_TRIAL"] == "1" || ENV["CODEFORGE_NO_AUTO_TRIAL"] == "1"

    cf10_bin = HOMEBREW_PREFIX/"bin/cf10"
    system_command cf10_bin, args: ["trial"], must_succeed: false if cf10_bin.exist?
  end

  caveats <<~EOS
    CodeForge 10 (v#{version}) includes CoreForge 10 (HalMaor/tap/cf10) and is governed by
    CF10-TERMS-EULA-1.4 and CODEFORGE-10-SUPPLEMENT-1.1 at https://codeforge10.com/terms/
    ($0.00 14-day unified trial + $0.50 free starter AI credits, no card or auto-renewal;
    set CF10_NO_AUTO_TRIAL=1 to opt out).

    Open "CodeForge 10" from Applications (or run `codeforge ui`) to start building!
  EOS
end
