class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.1"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-darwin-arm64"
      sha256 "92d7519a55bdaf4b824aaaf7b280ad82e71c8785bc285387b5b9659fdd3ae694"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-mcp-darwin-arm64"
        sha256 "3d522a816eac133a6de2dcf4c6c1ab5114c92a8db53d55e41de8f71edd9cb569"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-schedule-darwin-arm64"
        sha256 "b3c91fa1ead3ba5ec0619cd083dd2a79c53a66882042bd7b3e2819f475f67b49"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-memory-darwin-arm64"
        sha256 "bccae0d6802807ab9381e7380453b03741633db4f0611280c20e2cb01ca241e8"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-clipboard-darwin-arm64"
        sha256 "50bf11745955448fee12256da37e02345abb0c58da127fca326379bd04466a8a"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-darwin-amd64"
      sha256 "fcea5e3b15faccfabfac730209972bb18a0ded9702b03993d038a9c5d7abbcba"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-mcp-darwin-amd64"
        sha256 "ad309d3f5f6487a7794d6a8a846c149bdd9695a9e6d191b363a745d8e6ca3f93"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-schedule-darwin-amd64"
        sha256 "420f7a424c7db7a3f6ddc06428b898d10fb817d6a9454d0fc26a9921358d2e07"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-memory-darwin-amd64"
        sha256 "f98a0845960db91a1b8a6975c733c6d905b57a1f6f61c52c9ffe2a251bce50f0"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-clipboard-darwin-amd64"
        sha256 "23e235246b7c899e4ec6aa504d396f804bf7b293b0f6080c26f650fce180f33b"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-linux-arm64"
      sha256 "e4fffe42a3e62b63cda6f679a6e91492a3c9ac85180c90da3d34979d33831296"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-mcp-linux-arm64"
        sha256 "a7b7e3ce7bdf742261d90d78abcbdd1c4dd9ba7d11ed7145c22f67e194c00a54"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-schedule-linux-arm64"
        sha256 "a6e677d34d75f8129f0d569b8a1a1682bcb0f1796db34151aa000d2f6d3fd951"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-memory-linux-arm64"
        sha256 "4974345e6dc7130363f8cd8aa592b59fde8573941e14498bbb33d4049e1f78b0"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-clipboard-linux-arm64"
        sha256 "bb337337bfb8951b1ab646d8e82c7c2d73b8af2aabec2924a72076fb463878a6"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-linux-amd64"
      sha256 "efd39a4e48486e9277a8ed8931c9e52efa99e36eb98fe0387037596158ff9c28"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-mcp-linux-amd64"
        sha256 "6e4cf37ffcb5e9075639de180e92324fc7d33f3d5e420df5e06abd9f01c4314e"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-schedule-linux-amd64"
        sha256 "44238daed8eb5d0138e46cd1ec30e5bbc625810ef73b2f8416927adfe55455c5"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-extension-memory-linux-amd64"
        sha256 "d060a04b99716aa915caf96d9e8dad5079b4a39cd5f102568f725780375836c7"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.1/kodelet-clipboard-linux-amd64"
        sha256 "8abc6771a96f4ef36665728e7a5e2f77d8f7eceafb2eab8707a5f6f44a03676b"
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
