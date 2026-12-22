class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.5"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-darwin-arm64"
      sha256 "575d4e6b72669dc65df2cdfea96183fb7ad71dd488e9dc742b9e20f3b2f986b7"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-mcp-darwin-arm64"
        sha256 "14b89b15e5028ea2152e653bb17b729c945634d54442f5737135d7ef2cf9172c"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-schedule-darwin-arm64"
        sha256 "e5e8c6bb40f5211e06005c42865278fdcf4c4687a601de9f1cb73c9cf257e106"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-memory-darwin-arm64"
        sha256 "92964cb8890c1030d1043990bb3016f7784ce8ce3386f549784b606c00b11644"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-clipboard-darwin-arm64"
        sha256 "8d066e4d2ca666109993c11aa078e0e55a16566f646e879865567183539f946e"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-darwin-amd64"
      sha256 "78e03d00fd89acacc3691a9d51388372080bfeae711dd9840e32e827b593706d"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-mcp-darwin-amd64"
        sha256 "76a0d7d6cc303e0cf57fe878a8642c5ac3d6f4ac9c2adca35087f37948b904d0"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-schedule-darwin-amd64"
        sha256 "56770dfa7121516f7f97dae6d2e0b74093ab134843c45e0872341bb7b5ab0b70"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-memory-darwin-amd64"
        sha256 "b2fca665074437ce4823bf7fec7880f7fc94cb8bd061c54814e5fa7de02daccd"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-clipboard-darwin-amd64"
        sha256 "d64e94546f50674a45942084512649e80515e9eb9ac487a8048710d1ada01c35"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-linux-arm64"
      sha256 "7b2b7b175a224240595b7405f16b9c7227dd987f0f5b3c355ff3f6d076811d06"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-mcp-linux-arm64"
        sha256 "451dc8f169d379751fa283f9a4fd754ce79d56c2773072788c4c4efc5949ccf3"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-schedule-linux-arm64"
        sha256 "f9de53010886f6769c647afb620aa13b8ea33e7ae83f20488a7a409172e93cb9"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-memory-linux-arm64"
        sha256 "006fa9e30f6e803142905557d29437b64841a3481dc3c06747993ad9702ea59b"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-clipboard-linux-arm64"
        sha256 "c7abde76544aad91976e2e46e80c7e1b52062abbf4c5ffe0298af6638940518e"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-linux-amd64"
      sha256 "2a65fb5d397bca0b939f44111bec4db11df9dea759c4b3ab080cfed8f2146079"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-mcp-linux-amd64"
        sha256 "2d3168148831eb6a6e91d4f6c16fb270e0fd01bcdaa231bac73ceee424c97b37"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-schedule-linux-amd64"
        sha256 "63d43215e846d694490d7f5c98e57a52460277d6a90add725b7946d23644210d"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-extension-memory-linux-amd64"
        sha256 "c971064689d0cf956443534ce32e9b311a33b9ef8e68b2f60f74b7e46a552e67"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.5/kodelet-clipboard-linux-amd64"
        sha256 "2ad7b224e501915add3f81e1fd9623b2a705b5711ca4ccaeb520f4aa849f83b2"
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
