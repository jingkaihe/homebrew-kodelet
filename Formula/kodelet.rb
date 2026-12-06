class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.41-beta"
  revision 1
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-darwin-arm64"
      sha256 "1999526a040deb73d7a32b89e35b58c18234a60b5f9590e661e39b7dbd9f8c48"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "e6b9dfa851435bb641e83a062f19aabd54edfd39a96f1530180606c1d6073792"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-schedule-darwin-arm64"
        sha256 "3dc42c5e2691fa955d02dfc83271e0678402cc8866d2e43a48f17da69225142d"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-memory-darwin-arm64"
        sha256 "d2a91f473353a5b0fea70aca38792e40dc53b738d6fadc88448c00b3f18a4364"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-clipboard-darwin-arm64"
        sha256 "355be3233661c071fe41be0b4503d8fbba8af84b31d84e619b91446da44820f8"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-darwin-amd64"
      sha256 "0f993b5c874abf8ba3f715b00a7c541a949087fcafadfc346fb97888a7e52d9d"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "a9c30fec6631a078c7dea8dae082e9475530cb9c2575f8630ba8e15517a68535"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-schedule-darwin-amd64"
        sha256 "82c74b7ffd26a0960fd3ed7472987bc6b591655fd831bcdb11e143c2d27a7f2a"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-memory-darwin-amd64"
        sha256 "83bf8a1ec74249c6bdd44267826a403ed095b1943940140b2980c1ce64df36d5"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-clipboard-darwin-amd64"
        sha256 "c1d5675dab3623a4c2b764866d052298531081ba1b8e66cc4a1f0920cca8feea"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-linux-arm64"
      sha256 "b5be043244d9ea30b4f0a27c8e1da3a5448b3abf97fa3131bf128a62a3a3deb4"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "d3035b7082baef69b2ac44a6d79affdddf037b0b5b1b9a3de9e95e60e1b81198"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-schedule-linux-arm64"
        sha256 "eec6a7b13365c3bb8d1fc79a28c166e117066847b7e5140d95b48b1da3fb5871"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-memory-linux-arm64"
        sha256 "16a984e9c4beff6db7ecb229247bbc99f8b8894a8131d8151e0a6453670e95da"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-clipboard-linux-arm64"
        sha256 "cd0d4ceadcc2a5a53d9f404d52cd599819f9c8a9db3058662202d36f5b04be95"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-linux-amd64"
      sha256 "2881c497eb2ac8f6663c407793edb58a3ffaf7bfb9f977cb51df95d171beb41f"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "2289b18448aa9bb1ce51f0a12449b62529ded3f388c4bc33f95e6b74f6fb802a"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-schedule-linux-amd64"
        sha256 "9a651b857259e276f12d76823f003e66711569ef25b1ec6bc16b8de19c360bc2"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-extension-memory-linux-amd64"
        sha256 "5d69e309104f473ffd3d5add60cef2d3b7b05d91542ec633fabd095d02c52aef"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.41-beta/kodelet-clipboard-linux-amd64"
        sha256 "e173b2258479756a9ee7c966da7be9b97b4229d8d5cc896fafd2bc2bae07fb51"
      end
    end
  end

  def install
    bin.install Dir["kodelet*"].first => "kodelet"
    chmod 0755, bin/"kodelet"
    resource("kodelet-extension-mcp").stage do
      bin.install Dir["kodelet-extension-mcp-*"].first => "kodelet-extension-mcp"
    end
    chmod 0755, bin/"kodelet-extension-mcp"
    resource("kodelet-extension-schedule").stage do
      bin.install Dir["kodelet-extension-schedule-*"].first => "kodelet-extension-schedule"
    end
    chmod 0755, bin/"kodelet-extension-schedule"
    resource("kodelet-extension-memory").stage do
      bin.install Dir["kodelet-extension-memory-*"].first => "kodelet-extension-memory"
    end
    chmod 0755, bin/"kodelet-extension-memory"
    resource("kodelet-clipboard").stage do
      bin.install Dir["kodelet-clipboard-*"].first => "kodelet-clipboard"
    end
    chmod 0755, bin/"kodelet-clipboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kodelet version")
    assert_match "kodelet-extension-mcp #{version}", shell_output("#{bin}/kodelet-extension-mcp --version")
    assert_match "kodelet-extension-schedule #{version}", shell_output("#{bin}/kodelet-extension-schedule --version")
    assert_match "kodelet-extension-memory #{version}", shell_output("#{bin}/kodelet-extension-memory --version")
    assert_match "kodelet-clipboard #{version}", shell_output("#{bin}/kodelet-clipboard --version")
  end
end
