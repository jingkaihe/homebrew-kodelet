class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.8.36-beta"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-darwin-arm64"
      sha256 "edb759eeb3a9dff3f9f6eda17122f13a0c0a498e980fb9d6747da7b6a7adf49f"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-extension-mcp-darwin-arm64"
        sha256 "956bff949095065b5895628728e32f2f7445b0a5c9ed6056e6f76fde35f79452"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-clipboard-darwin-arm64"
        sha256 "de28c5ed7a8aff2073bd78c188f33c9907e5c26c45802b2d5737993da6f9768f"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-darwin-amd64"
      sha256 "c71111212cd54cd737f7eae15c2836f8313618fad2bd02d647bceb86051fa020"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-extension-mcp-darwin-amd64"
        sha256 "ecb0521bef494c59826f533fc04c070c046ad3c2ffbcdb40caf7026c07b16f10"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-clipboard-darwin-amd64"
        sha256 "2557e83dbdc1abef0a3566873c0e726b9e5aa38320eeb1e04df00d506353da6e"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-linux-arm64"
      sha256 "470f2923d31d82aad81b066794fb0e9f4bdba7ebac4a8c403449e525a358ac7c"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-extension-mcp-linux-arm64"
        sha256 "0977dc05aba560b365e3a7f948b59d3c3086bf8557657488060a46cac925d4b7"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-clipboard-linux-arm64"
        sha256 "e7f873f4953652872d5efc15e2794fb8258e5f07139ff54de76f3e9c6baa81ce"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-linux-amd64"
      sha256 "d889119817f06ddd45aaed5c221becef2bd337326ef071a3b1cd4c68c1d10d9e"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-extension-mcp-linux-amd64"
        sha256 "58421d9a5295342be095d050387dcc065bc494d6a2ff976fd04c66de4acdaaeb"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.8.36-beta/kodelet-clipboard-linux-amd64"
        sha256 "36a831ee415f8b3118978fe2158e7c9d2dfd95968c75881e1eeaa264b5d332bb"
      end
    end
  end

  def install
    bin.install Dir["kodelet*"].first => "kodelet"
    resource("kodelet-extension-mcp").stage do
      bin.install Dir["kodelet-extension-mcp-*"].first => "kodelet-extension-mcp"
    end
    chmod 0755, bin/"kodelet-extension-mcp"
    resource("kodelet-clipboard").stage do
      bin.install Dir["kodelet-clipboard-*"].first => "kodelet-clipboard"
    end
    chmod 0755, bin/"kodelet-clipboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kodelet version")
    assert_match "kodelet-extension-mcp #{version}", shell_output("#{bin}/kodelet-extension-mcp --version")
    assert_match "kodelet-clipboard #{version}", shell_output("#{bin}/kodelet-clipboard --version")
  end
end
