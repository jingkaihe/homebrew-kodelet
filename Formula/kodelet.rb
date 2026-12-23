class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.6"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-darwin-arm64"
      sha256 "3eb0139f0741bd9b925d66d283d213683476d7a2aed810c9278666fc8c3679ff"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-mcp-darwin-arm64"
        sha256 "72dfcc33c74e00af5b9260675024a7a8906b4d7b435ebf6d3af3cb46bd47e1b4"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-schedule-darwin-arm64"
        sha256 "4420d208178304a689fd63b161dbe6e616ca3a6d52f7d4c2b0f7e99a5b7e4675"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-memory-darwin-arm64"
        sha256 "3ef821621575d0325c6e130a2596f264ec11270fb05c9a246e7c9d806d3ce82e"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-clipboard-darwin-arm64"
        sha256 "a8a900ea8a0a42ce3232375ee093f8cbe275cfcf4e6613fa1a071123e2f463e7"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-darwin-amd64"
      sha256 "b5a7ec902cef1fd945e4911b5f73db4ed3742fdc129d84ed2e4b6134f81674fe"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-mcp-darwin-amd64"
        sha256 "5fe4f9c05c545ae4d61ad81151386e5799f78fff24a80962dea1927426ce46f0"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-schedule-darwin-amd64"
        sha256 "34984ddfe3b5531d6cb38aa80d7bab9841dfdcacb0b3cdf911f3b228583d6394"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-memory-darwin-amd64"
        sha256 "be7cb91778f2dab763f5b25d93f98c723104f2fb0aa7ed898855a0d2ba8a1163"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-clipboard-darwin-amd64"
        sha256 "f096c1d0606b6108e7f7ce456e65bb3465ad94fe0ef5999cbb469490d6f7b325"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-linux-arm64"
      sha256 "c746c6c6d1118b175c55606c96f36e465ac3eb8b431e1ae97bd1944e9b7e633a"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-mcp-linux-arm64"
        sha256 "8aa70a056df32029a4f85696a930c5f247a1f698253729033259295385fae6bd"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-schedule-linux-arm64"
        sha256 "552983181e4c666dda0cd14fd176ffaa13267f0fa9d4d7fb11a4b37a5bdec988"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-memory-linux-arm64"
        sha256 "67bf1878e07aee5c414071eb5a2277d6072bed4105d9508be2db2a2190e1c802"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-clipboard-linux-arm64"
        sha256 "24d333fb4b86851d479584149757dadc0cf22a7bdde1c14f8a02e3d70cd64be9"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-linux-amd64"
      sha256 "e204eead940a37ea564fbe2bfa5120352fe7204cb819310ee1708ee3bee7961a"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-mcp-linux-amd64"
        sha256 "8ddc8a8cde9547e9082ffa6a3ec0766919fca3d7390ab763d4bad140ac0ab3e1"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-schedule-linux-amd64"
        sha256 "f71409fb910d882ce89cf58ceace781c2817be1052118f2cc7702fe07318ecec"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-extension-memory-linux-amd64"
        sha256 "e2cf6a02e0fb484f6d36868d82a4ac7ab87ff86aa2694106441bec4280dfab1a"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.6/kodelet-clipboard-linux-amd64"
        sha256 "82c5cb334b6a63fbe65c4011b194adcab5c1af24c5b896704a933ea9eada34c6"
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
