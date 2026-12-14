class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.2"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-darwin-arm64"
      sha256 "e1226ff63446732c107c3e51480a3e902d8e19b58c0d88b74924091a816b22c4"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-mcp-darwin-arm64"
        sha256 "3713e9ed861c67c86f42ad58fcd14cacd275f15290074544953670dc1b9907eb"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-schedule-darwin-arm64"
        sha256 "df00aad2c91a10933254af0d9d9850b8e54c90af3e0cdab6657b96d76d20b784"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-memory-darwin-arm64"
        sha256 "c598d3a3b72f9e49d528e70de06c8ebcc8dba31b081158a1cf229500fb5613d2"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-clipboard-darwin-arm64"
        sha256 "14db17f562b6cf17c48e3828def94bba5262886b07fb31894384c375df789304"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-darwin-amd64"
      sha256 "530d62b1092ed354038ffbba76db0d45d8c8ab182882093f00745491edcc9a7d"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-mcp-darwin-amd64"
        sha256 "967b252b259a42522d58734fe1e8c448243a5a77c8a84884f9292eb7b779b221"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-schedule-darwin-amd64"
        sha256 "d451e18b975981d292c6eeecef26d56216ca43a6d40b9bc6c4e2c3f74941d82c"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-memory-darwin-amd64"
        sha256 "3b5fb11e303964a1e7e29f8e4cf0feac981228e98176ec660e40e7dc0038ac3a"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-clipboard-darwin-amd64"
        sha256 "8a9272fd8ff536fc2a7f95f1a6d91db54a30da443e5a2fd6693376ebcce56291"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-linux-arm64"
      sha256 "835391bcea3fa26e77452a828dc407079bf770c945e7d864e6a5d7ce4d7da5d2"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-mcp-linux-arm64"
        sha256 "7e2f3718b468bb312a341d6e3951a7e58cd5d9a7b2307b7064c633705e324862"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-schedule-linux-arm64"
        sha256 "ecaefe425dfde8317bb0ec7ba7c5eb7ffd7fdd18e3c2d2d51dde1c691eefeb55"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-memory-linux-arm64"
        sha256 "7bb0215dcf485646e2ba62ce76ed54eab6e7e88ac721dddff1f6114cc87724af"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-clipboard-linux-arm64"
        sha256 "4983ccd0ebc921a69fceeed03900d4b240efe12daf9b599aa8b1ac6a7e8bbc7b"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-linux-amd64"
      sha256 "c529ac861cfa00db005c48d7f6243537a219299624e06434ecc50d98a5c221d2"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-mcp-linux-amd64"
        sha256 "23f4f9d0fe03c0e71c1a7b1323e023ec2673d5e4523c90c30a426d6edb809520"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-schedule-linux-amd64"
        sha256 "97462620e585752c5c13fa7f583262afcb8aac8ee9633356dd24b2884beee520"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-extension-memory-linux-amd64"
        sha256 "07598947aba7c68504048bba16173c74d98be18f79c0686567b9578cbd437fc6"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.2/kodelet-clipboard-linux-amd64"
        sha256 "4d62712cdb063487407b177818a158c6044f5da6cde268c1436b993f12751cb9"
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
