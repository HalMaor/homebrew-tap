class AnubiszAuditVerifier < Formula
  desc "Zero-network NIST FIPS 204 (ML-DSA-87) CycloneDX 1.6 CBOM & Dual-Math WORM verifier"
  homepage "https://anubisz.com/architecture/"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HalMaor/anubisz-audit-verifier/releases/download/v1.5.0/anubisz-audit-verifier-1.5.0-darwin-arm64.tar.gz"
      sha256 "e248dbd239a24a0c58c765b292bbb768e74ed0e525346878e89851431be07c91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HalMaor/anubisz-audit-verifier/releases/download/v1.5.0/anubisz-audit-verifier-1.5.0-linux-x86_64.tar.gz"
      sha256 "bf826ac75459509894a44e4b4d59cad22830b4b44c20c1a688250b97be9a8f36"
    end
  end

  def install
    bin.install "anubisz-audit-verifier"
    bin.install "anubisz-claim"
    pkgshare.install "examples"
    doc.install "README.md", "LICENSE"
  end

  test do
    system "#{bin}/anubisz-audit-verifier", "verify-cbom",
           "--cbom", "#{pkgshare}/examples/sample-signed-cbom.json",
           "--bom", "#{pkgshare}/examples/sample-cyclonedx-1.6.json"
  end
end
