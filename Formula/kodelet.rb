class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.3"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-darwin-arm64"
      sha256 "7826483f50475f401e56c2443905a8dfd9984516e95cfd53c0ba36b5823b6883"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-mcp-darwin-arm64"
        sha256 "9b3188412cc79951db2ddc522ad974c69768196b9a2eeba730116ff97fd77eb5"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-schedule-darwin-arm64"
        sha256 "d63c9d8778841e6a057075f5a898c430563d349a1a16c4699bafa3f7e726bf43"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-memory-darwin-arm64"
        sha256 "c6226e3925eaa5d568b1c4b32ef5ed8259ba783a9d5231d76be1d60350bee7fe"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-clipboard-darwin-arm64"
        sha256 "1ba83abdde22f6dd4c626eecbd80df0f6b487f2939d131d7872be13bce7d393e"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-darwin-amd64"
      sha256 "6cd6d769ec09c100f25b2384ff8ea8720f486aeeaa8a06cc7785a05a390cd29a"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-mcp-darwin-amd64"
        sha256 "f67a5e47316cccd9789632843d83d98d92bc396300f9dbe6c92b6156f7867134"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-schedule-darwin-amd64"
        sha256 "e0e1539d85a40143ae1770ef272b0f08c7b3d691bf4f4cd5cb9785818cbe073a"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-memory-darwin-amd64"
        sha256 "32233d8af6be4f9a64f0d10d8790a37d4c5656ed0d8b5658d9c2cbe88cb692a0"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-clipboard-darwin-amd64"
        sha256 "516a9649ec96222906a1d96c4f4618c2e9812e1ef5f71d2fc093578e12ea0ba1"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-linux-arm64"
      sha256 "7fc40fb5811136b8dd5c25c277e24082f4a9a4bc8c620afd6ace8b1765024670"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-mcp-linux-arm64"
        sha256 "ec4b53bed6621e421cd2419396d8e35163f73a377cf174285c05421975a11d58"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-schedule-linux-arm64"
        sha256 "df2fdaba3c1f170a46519eeb43691ca33030601b2a2ee19354ffbfff94e5e6bd"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-memory-linux-arm64"
        sha256 "ac1880aaba20ff68f7c47d251f3c00425f8f1c300cfb54b20ecf8f27a9cef57e"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-clipboard-linux-arm64"
        sha256 "3dbccfa5a6aa0ec3ccd7b9b7e6ae5b151664dd35e32dfc27ab59991989561fe5"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-linux-amd64"
      sha256 "6e4fd9772ebfbba836f3b775b6d953c961c8d4b8a7b846c4e31fa672e7dc3a7e"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-mcp-linux-amd64"
        sha256 "56b35a29084e7bb9fc6b6e08413dfc3937618851fba24fd761abe5b46015ba25"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-schedule-linux-amd64"
        sha256 "108d9ac33ee0ead43c6fed91f3617bce73e35e44af6e30729f2f4bf8c043002c"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-extension-memory-linux-amd64"
        sha256 "4020a99b6b291c2d5c924d8e6b078c76039bb040c81939cd304dd9e932e11184"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.3/kodelet-clipboard-linux-amd64"
        sha256 "74cc6d65ba1fbedcd9580c18f01769cd90049a5f30f50791082997893f73bf8a"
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
