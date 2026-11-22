class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.33-beta"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-darwin-arm64"
      sha256 "14daa03701a5d807d196b89d5f0bfa728608ccdcc6be64d98231db8fb63ef779"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "77fc656add34a065d1d22d17b893f64f53243526d0bae32e2e0b04d5aad7899e"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-darwin-amd64"
      sha256 "7bc6e617359fd11d156be6aaea6a18f47041aea93e84a04f0f88c4dddbc980c0"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "6cb4c342303a189010cb5f5ffcb5dab81e19c35df5fdeefdfe0eaaee0eef5ffd"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-linux-arm64"
      sha256 "e83c025dd202080cf01ff581f74a781656b6f89e710dd82ff443fd8b8e430008"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "b2c74be8aa068048902830edc25d31032e55297701e1f9b4273f04332eabacc4"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-linux-amd64"
      sha256 "bdfdf939ce855d269c9ab2eb9814118860379440ad6e7918f3ac84ce340ae885"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.33-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "fbc561f7d15b6dbfe73fb80a04ccb95cbbdbc51d596a54788a139d1969c1f128"
      end
    end
  end

  def install
    bin.install Dir["kodelet*"].first => "kodelet"
    resource("kodelet-extension-mcp").stage do
      bin.install Dir["kodelet-extension-mcp-*"].first => "kodelet-extension-mcp"
    end
    chmod 0755, bin/"kodelet-extension-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kodelet version")
    assert_match "kodelet-extension-mcp #{version}", shell_output("#{bin}/kodelet-extension-mcp --version")
  end
end
