class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "{{VERSION}}"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-darwin-arm64"
      sha256 "{{SHA256_DARWIN_ARM64}}"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-mcp-darwin-arm64"
        sha256 "{{SHA256_MCP_DARWIN_ARM64}}"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-schedule-darwin-arm64"
        sha256 "{{SHA256_SCHEDULE_DARWIN_ARM64}}"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-memory-darwin-arm64"
        sha256 "{{SHA256_MEMORY_DARWIN_ARM64}}"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-command-web-plugin-darwin-arm64"
        sha256 "{{SHA256_WEB_PLUGIN_DARWIN_ARM64}}"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-clipboard-darwin-arm64"
        sha256 "{{SHA256_CLIPBOARD_DARWIN_ARM64}}"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-darwin-amd64"
      sha256 "{{SHA256_DARWIN_AMD64}}"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-mcp-darwin-amd64"
        sha256 "{{SHA256_MCP_DARWIN_AMD64}}"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-schedule-darwin-amd64"
        sha256 "{{SHA256_SCHEDULE_DARWIN_AMD64}}"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-memory-darwin-amd64"
        sha256 "{{SHA256_MEMORY_DARWIN_AMD64}}"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-command-web-plugin-darwin-amd64"
        sha256 "{{SHA256_WEB_PLUGIN_DARWIN_AMD64}}"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-clipboard-darwin-amd64"
        sha256 "{{SHA256_CLIPBOARD_DARWIN_AMD64}}"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-linux-arm64"
      sha256 "{{SHA256_LINUX_ARM64}}"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-mcp-linux-arm64"
        sha256 "{{SHA256_MCP_LINUX_ARM64}}"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-schedule-linux-arm64"
        sha256 "{{SHA256_SCHEDULE_LINUX_ARM64}}"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-memory-linux-arm64"
        sha256 "{{SHA256_MEMORY_LINUX_ARM64}}"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-command-web-plugin-linux-arm64"
        sha256 "{{SHA256_WEB_PLUGIN_LINUX_ARM64}}"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-clipboard-linux-arm64"
        sha256 "{{SHA256_CLIPBOARD_LINUX_ARM64}}"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-linux-amd64"
      sha256 "{{SHA256_LINUX_AMD64}}"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-mcp-linux-amd64"
        sha256 "{{SHA256_MCP_LINUX_AMD64}}"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-schedule-linux-amd64"
        sha256 "{{SHA256_SCHEDULE_LINUX_AMD64}}"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-extension-memory-linux-amd64"
        sha256 "{{SHA256_MEMORY_LINUX_AMD64}}"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-command-web-plugin-linux-amd64"
        sha256 "{{SHA256_WEB_PLUGIN_LINUX_AMD64}}"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v{{VERSION}}/kodelet-clipboard-linux-amd64"
        sha256 "{{SHA256_CLIPBOARD_LINUX_AMD64}}"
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
