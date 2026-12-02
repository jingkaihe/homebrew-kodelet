class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.40-beta"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-darwin-arm64"
      sha256 "05cdbd7f65889b061fd09e5cf776221a51a2b97b049fd6f7ea601bfba7c4e3dc"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "6d2aa4dfcdb7af493e53c33f7bc73853ae27e9421190ec7ba0e513a60bf351c8"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-schedule-darwin-arm64"
        sha256 "179c2b07a23f189632a193150c6df853c3ddeb1127b19fc5835e885b78fa7d07"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-clipboard-darwin-arm64"
        sha256 "25bc08aa7c0fbcc27ca4f5e6ff37d4a82b520f95fbeb85150defc7e8270a3f96"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-darwin-amd64"
      sha256 "c8e210fbe9595f99cf9c13c57bad810434f7a501d3d95d74495ae579cfa48b83"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "d98a665d33b3f9f786a38bbe9b0cc22f7d82f5eadb76e42c1302188146029cbf"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-schedule-darwin-amd64"
        sha256 "ca2c2522d6e9eb01a6df3115f48c3b39969e73a4dd8752e5ca95e325ba6fa258"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-clipboard-darwin-amd64"
        sha256 "5365158a7c64cab9d2b986c73c21233ea768495d1628362246384ace0d38c5d3"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-linux-arm64"
      sha256 "5d0ab2bd629283b31030f52693c21a56692acb43daeb96f133356982f4359a28"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "bd082e6a0981bf25e29da36b58c9ac42557bb7e596f1853949ad0cab06c3186a"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-schedule-linux-arm64"
        sha256 "93f89604aa1d45edaa97a5b2875b24341e161f53f915315406baa40d85d38fbd"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-clipboard-linux-arm64"
        sha256 "e9f770c79875c14721518fd6b266e667fbbd19c4a20a42540be8f1d2a1144e1b"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-linux-amd64"
      sha256 "369472ba28b8b7652c9c2b8281f9b379a238b80281f85739ef7782366edd5286"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "9127cac9255a4d20f2eda2d0ce4d515a82fe92d89e5a450cf97277f0730a5e3f"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-extension-schedule-linux-amd64"
        sha256 "7cb88c14d3b5b40b2ee87a88c799c98a50d3545b88c97ba3dddacacbc2bcee74"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.40-beta/kodelet-clipboard-linux-amd64"
        sha256 "b9b7651aed71228d62dee63a7f63fb3a6d06b1fcee534678bb5bf2a3752d0567"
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
