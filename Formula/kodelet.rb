class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.38-beta"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-darwin-arm64"
      sha256 "095d5f72e7e640d2f58e4d65ac06a8719a8adfbcf6a402269d76efecac88ac89"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "fbf82d1069088eff174866bd3ac1d953a492a756d3792507f5663d3f22351575"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-schedule-darwin-arm64"
        sha256 "5987edbb4bb43b749df7cf244d090fb01fa6c1e471dfe3e82a01a04fdef05a6b"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-clipboard-darwin-arm64"
        sha256 "de1857ee75c3dceabd05eb781888377427060a72001e5df5ec0b5bb74c45d45f"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-darwin-amd64"
      sha256 "94f314659cd46c6dc19ec22225b67c7d5e07053301e26639c47bde5ff4fed6bf"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "3c3e59789464f89cde2596adbcd36aa1327d2956ad6fd59704661be6494b5a6f"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-schedule-darwin-amd64"
        sha256 "3d89897bb2b7a43ac91db7c32b47193e1a9146f699f04388b822d127778f1b3a"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-clipboard-darwin-amd64"
        sha256 "619f2b93955effb9fbbdaf9aa9f5a869c55fc0aa1485a44dcd26f533df0c3ed5"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-linux-arm64"
      sha256 "a2ff88de100cbc7057e567afdb213790d57ff28cf8db651646ec47e6619e6003"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "d066cd9f637f921df8951a28037ee684eb84f222208bd7b01269423e59c90dfe"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-schedule-linux-arm64"
        sha256 "19760c1a36d0540fd6eddd05b99ad76eb0b762961fd6a33529ec4c73c8fc1b03"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-clipboard-linux-arm64"
        sha256 "67a3b51dd9fd2e25dc61c82ae99e7d5274bb938c1e4d6f0f74ff53f3c22b3347"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-linux-amd64"
      sha256 "e44b5a3d2b9d6434218cf0e3379f62143229880fa0a56b6846c6888c3da264e5"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "85068d543be72eff6903a803f628b8b13bf3112f8a3dec8807687e2e911e4b91"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-extension-schedule-linux-amd64"
        sha256 "7e7195f34624943f7b0e3205721a42bbe635f2f49abeec52d63351fde0453a69"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.38-beta/kodelet-clipboard-linux-amd64"
        sha256 "6834daf0843655d3cab41a517d81f4b740af7103f2326103c0a25fa6603228fb"
      end
    end
  end

  def install
    bin.install Dir["kodelet*"].first => "kodelet"
    resource("kodelet-extension-mcp").stage do
      bin.install Dir["kodelet-extension-mcp-*"].first => "kodelet-extension-mcp"
    end
    chmod 0755, bin/"kodelet-extension-mcp"
    resource("kodelet-extension-schedule").stage do
      bin.install Dir["kodelet-extension-schedule-*"].first => "kodelet-extension-schedule"
    end
    chmod 0755, bin/"kodelet-extension-schedule"
    resource("kodelet-clipboard").stage do
      bin.install Dir["kodelet-clipboard-*"].first => "kodelet-clipboard"
    end
    chmod 0755, bin/"kodelet-clipboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kodelet version")
    assert_match "kodelet-extension-mcp #{version}", shell_output("#{bin}/kodelet-extension-mcp --version")
    assert_match "kodelet-extension-schedule #{version}", shell_output("#{bin}/kodelet-extension-schedule --version")
    assert_match "kodelet-clipboard #{version}", shell_output("#{bin}/kodelet-clipboard --version")
  end
end
