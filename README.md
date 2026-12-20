# CoreForge 10 Official Homebrew Tap (`HalMaor/tap`)

Official Homebrew tap for **CoreForge 10 (`CF-10 v3.1.4`)** on **macOS Apple Silicon (`darwin-arm64`)** and **Linux Desktop / Server (`linux-x86_64`, `GLIBC <= 2.34`)**.

Uses Homebrew Cask binary extraction so all Ed25519 `BinarySeal` artifacts (`BINARY-SEAL.signed.json`, `EULA.md`, `THIRD-PARTY-NOTICES.json`, and native runtime libraries) remain byte-for-byte intact without Mach-O header rewriting.

## Install

```sh
brew install --cask HalMaor/tap/cf10
```

*(Linux OCR note: install system `tesseract` `>= 4.1.1` for scanned-document and image OCR. Windows `x86_64` is currently "In Qualification" — see https://coreforge10.com/#compatibility.)*

## Activate 14-Day No-Card Full-GPU Trial

1. Request your 14-day (336-hour from first activation) trial key and accept **`CF10-TERMS-EULA-1.2`** at:
   https://coreforge10.com/#trial?ref=homebrew&ch=pkg
2. Activate and verify seal (or run `cf10 ui` for the `127.0.0.1` 1-screen setup wizard):
   ```sh
   cf10 activate --license-key <YOUR_KEY>
   cf10 verify-seal --require-compiled
   ```

## Documentation & Verified Claims

- **Website & Account Portal:** https://coreforge10.com/ · https://coreforge10.com/account/
- **Technical Whitepaper (Edition 4):** https://coreforge10.com/whitepaper/
- **60-Second Reproducible Demo Kit:** https://coreforge10.com/downloads/DEMO-KIT-V31.zip
- **4-of-4 Co-Signed Public Claims Ledger (`v3.1.0` on macOS Apple M4):** https://coreforge10.com/cf10-claims.json
- **Terms & EULA (`CF10-TERMS-EULA-1.2`, SHA-256 `cc9b9563…`):** https://coreforge10.com/terms/
- **Official MIT AI Plugin Wrappers (`v0.4.1`):** [Claude](https://github.com/HalMaor/coreforge10-claude) · [OpenAI Codex](https://github.com/HalMaor/coreforge10-openai) · [Google Antigravity](https://github.com/HalMaor/coreforge10-antigravity) · [Gemini CLI](https://github.com/HalMaor/coreforge10-gemini-cli) · [xAI Grok](https://github.com/HalMaor/coreforge10-grok) · [Cursor / Windsurf / VS Code](https://github.com/HalMaor/coreforge10-cursor)

## License & Legal

- **Tap Formula / Cask Metadata (this repository):** MIT License (`0` compiled engine binaries included).
- **CoreForge 10 Engine (`cf10` / `cf10-agent` / `cf10-mcp`):** Separately downloaded proprietary compiled software governed by `CF10-TERMS-EULA-1.2` at https://coreforge10.com/terms/ (`© 2026 Accurate Ventures, LLC; commercial distribution transitioning to CoreForge 10 LLC effective January 1, 2027. All Rights Reserved. U.S. Patent Pending.`).
