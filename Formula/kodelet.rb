class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.10.1"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-darwin-arm64"
      sha256 "32667c1845d989735eb5fca129dd53d6e34ec8a68ef1f8de3317ebd8471c2507"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-mcp-darwin-arm64"
        sha256 "dab8bf9dfe7355533a8da714ca7347117efcfe356b5d721b41b32b89869efc4a"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-schedule-darwin-arm64"
        sha256 "790d3c424ab115aecaf036038f1abd5bdc960fc0acfcf822e9685f60853a991f"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-memory-darwin-arm64"
        sha256 "8a316df761c84f900cf1393be11643efb516f6eb5e4a0cddfd5b8ef5325f5b1d"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-command-web-plugin-darwin-arm64"
        sha256 "a96e59915818e4619efe0a1ef53b9c544ead5c78afdcee4fc16950469c5496a2"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-clipboard-darwin-arm64"
        sha256 "3e67b53c776107a1627e7a96fa17514c24ce712d6bebd09c1129196ae24bb830"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-darwin-amd64"
      sha256 "4f03f7184025de445271f8e0c336095ae25751f8ee08f6babba213966e22d519"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-mcp-darwin-amd64"
        sha256 "4d29cf2e35ceb19349f72720e2487769fcca739ee8109be24028be89e588922f"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-schedule-darwin-amd64"
        sha256 "19812ed522ffccbb3180295aff603033cb3370ceb846689a6a24bfeac4235511"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-memory-darwin-amd64"
        sha256 "8b3015b6ca836abdc6fb09e59e0b9debe45130e3ef817034e6cb5176a2474df8"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-command-web-plugin-darwin-amd64"
        sha256 "4b5fa15938df19199533e025c0b649c2b7883e86da985b62559a2e2ff629a4f3"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-clipboard-darwin-amd64"
        sha256 "562c24982b1e66ba4a396e7f6f2d4d4ef97978cd6f5616bcedbbca043af30e3a"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-linux-arm64"
      sha256 "b3316c90764d2a4ecde0173285254335bb9f4a8f5f3329b8616920c57d263c15"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-mcp-linux-arm64"
        sha256 "14188aa2bb92635763a94a8306004d9ddc00135c35e5a475b40287605a89aa71"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-schedule-linux-arm64"
        sha256 "c83aa048a8be840d6ccc687fbbdadc695c8b36dc602ac79edf35b2bdf827c5cd"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-memory-linux-arm64"
        sha256 "8e152050c8cc66889bee1a50e0601af5315d98f9eda173b8ddfa4eced2e31524"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-command-web-plugin-linux-arm64"
        sha256 "f5930ecac7af8c77e0048dadad5f7509a2c3c7bcac14e8794c94bfe2a83f7712"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-clipboard-linux-arm64"
        sha256 "c952dfd7312cb1cc917dc7c9b715805bac60536c7794e1a066e6235415bc8bb7"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-linux-amd64"
      sha256 "0bf3b7f2f14e8ab926053d47de158f9e4da86ddee845137a1b90c40c9a3975ad"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-mcp-linux-amd64"
        sha256 "1d24f46ec4a391c27e862c79859a020d4db6f5e3301020f9722ec21201db6958"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-schedule-linux-amd64"
        sha256 "d689a3ac3cd408d2b55eeaaa8c2a0a6f81615e7ac23746cff77bf3254da35d22"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-extension-memory-linux-amd64"
        sha256 "b73c0d2f28b3f0ae131abbeb1e2f7637cabe54f62862da88e44079b3731bc4c7"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-command-web-plugin-linux-amd64"
        sha256 "568e2b74d9d932df4c90898a135aecf4eeae027cded77b02dee1222e9e5c75e0"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.1/kodelet-clipboard-linux-amd64"
        sha256 "fa7f01f233b2252137019527aa1b4286ba7ea06364d0b0c311f5a6a45bd8d724"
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
    resource("kodelet-command-web-plugin").stage do
      bin.install Dir["kodelet-command-web-plugin-*"].first => "kodelet-command-web-plugin"
    end
    chmod 0755, bin/"kodelet-command-web-plugin"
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
    assert_match "kodelet-command-web-plugin version #{version}", shell_output("#{bin}/kodelet-command-web-plugin --version")
    assert_match "kodelet web-plugin source", shell_output("#{bin}/kodelet web-plugin source --help")
    assert_match "kodelet-clipboard #{version}", shell_output("#{bin}/kodelet-clipboard --version")
  end
end
