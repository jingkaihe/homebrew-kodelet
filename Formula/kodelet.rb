class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.4"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-darwin-arm64"
      sha256 "f3ba93eaec05f8267d439b73ab735fa2139c6e62334debec7d87a9d515231b98"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-mcp-darwin-arm64"
        sha256 "16da0b65bb060b4955c4b5e96bb27faf88b6409f98880ddbc9fb80ef179d5bd9"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-schedule-darwin-arm64"
        sha256 "4b9a466dd0a0c29a08b7aa98c8526b4bffa97c200a96efaa9af328e468360b85"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-memory-darwin-arm64"
        sha256 "334cbbeb27c20ea9813f8102e60b67fef43d388bc5c94a21df69c026b080ef61"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-clipboard-darwin-arm64"
        sha256 "bd58655b8fa7817f36b570be012bd7560defca1d66de8ecc7cef87a522ffed76"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-darwin-amd64"
      sha256 "8fbb61808ff35442d2f9a5148c3e406f85a27e9af8a06c3b2d69584417a3fb3c"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-mcp-darwin-amd64"
        sha256 "cc92400802b8a9ab6a708f0b7849bac7954e24ddb650a8091db576dc2da0e1ab"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-schedule-darwin-amd64"
        sha256 "a88c6d482604e79362aac7b32796bcca5dafc7cce437c65c74de2ad6edb78616"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-memory-darwin-amd64"
        sha256 "34ec72faf3aecfd6a39501d623f0f6fffa608000baa45af7c41ae97b3d255cf3"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-clipboard-darwin-amd64"
        sha256 "d53533c087dfb4dfb823b4f3ab5e4e050bc42fd897791ff8b9f784f3cc203ebe"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-linux-arm64"
      sha256 "a066f61d6e1d4f609195c527dba1176f0472ca2aafe633605c1cea35b6a3edb1"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-mcp-linux-arm64"
        sha256 "1cb9b7bc1eb3297f990aa3be7cf5bfb0b70a028a1f88e4bf08b467aa5c36d8dd"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-schedule-linux-arm64"
        sha256 "45100f8121ef67876b425ac49c0507a09d1fdf1a8199e4d311d1941c24cd3066"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-memory-linux-arm64"
        sha256 "5728adbfeb34b89cfd531c00061984cce5f9549c508e11bf9918fc058d9ee3d7"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-clipboard-linux-arm64"
        sha256 "b4fb183707e4c440d693a343ad60355f656c3e8591fae514206586c1f29405eb"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-linux-amd64"
      sha256 "0e295b11716396bd7cd8d20a8e118f38fb7725f98a5ac3752d1dd4275236962b"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-mcp-linux-amd64"
        sha256 "4cb30fffe0b66cef007f94b3290566e3d35f8a91bf879b6726c52aaf1a8214c1"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-schedule-linux-amd64"
        sha256 "f2c845e71f8cfebfb09edefa74910160b0686a9ba82277fc39a5d07efd66376c"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-extension-memory-linux-amd64"
        sha256 "f66a8af139fd1d37bcbb2a2f357a841ffb297d8c6fd86ec13afac8db73ac63f7"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.4/kodelet-clipboard-linux-amd64"
        sha256 "939eebcc534cd564856cec8143acbc81f1d9c2b0e92a677a763a6135f0ff8f48"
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
