class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.37-beta"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-darwin-arm64"
      sha256 "5288e3108a7d52551c9b4df75ea229a0e44dc1554b4b8cb06ddd2b6a5385c8c0"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "a8934e28dda559772d41929f7a13c16387cc87f51ae1310ec153462cde39d6d3"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-schedule-darwin-arm64"
        sha256 "a1a79835311fd4db3718fe19158529db848bc304af26c75e64398288c697d533"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-clipboard-darwin-arm64"
        sha256 "9cbba43c78b096753f52566aecdc2cd70ada451cceb79ebd74f5a4da947547c9"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-darwin-amd64"
      sha256 "0b53041947ccd2573912717ce722eccb08ca52fc70ee5ba53f973631212c284c"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "879bd6b9eef4142d3c11184a18860b99f3ae3cb5c31e066256aabb016f3b1591"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-schedule-darwin-amd64"
        sha256 "755385afea2b0adc39661867743fdbdb0d33752d3dc327f07f1033916ac8e115"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-clipboard-darwin-amd64"
        sha256 "5d0b94af754f740bfacf16835c5c3d2f617604d56204d5dde2fe7981a4996a43"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-linux-arm64"
      sha256 "e2d7768e05180ec4c9dee1e4c25975fd18d054a98bc5e74e8011818e1e0b261c"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "8cc36d4438c3d4392331a76181250bef97306e9b060824bd1176dad134e7f3f6"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-schedule-linux-arm64"
        sha256 "dd0c3d866c2a5d0cf90e5c992d642c8397719f9617678b38c7132f44401581eb"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-clipboard-linux-arm64"
        sha256 "8ee81c2008993e2db5edc82657e0b39bc12f3e0d1ef943d4f2719281db606dc1"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-linux-amd64"
      sha256 "ae8a7e84ac84a5133aac75b077f716dde0dfc7478456e14aed570c2cf6c48187"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "16b2cf39c6600f20521a2e6e9cbfc00696d411cb73023a30c3245c97dfdb58b4"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-extension-schedule-linux-amd64"
        sha256 "b007f2b9dd962c8fda462762dfc4186bb48673dd42ca05be2d235bb6af5b25e4"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.37-beta/kodelet-clipboard-linux-amd64"
        sha256 "2b7e453b2e57f38d6984431e326f04e59604467834e2aa804f5e4e7765d2edc4"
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
