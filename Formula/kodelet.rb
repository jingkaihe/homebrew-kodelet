class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.9.7"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-darwin-arm64"
      sha256 "0df7d23ad8ee9b16d522bbbc1a27a68e4d00b87c9b5bc7ac83b1138e26b4608e"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-mcp-darwin-arm64"
        sha256 "f1b3347ef91a5844ab0baea58af1a000e27665b74e80c2a11fd047318d0a1a92"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-schedule-darwin-arm64"
        sha256 "252586d18d9677f06745bb87486bda2fa41327949001e76440209bd628229bd9"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-memory-darwin-arm64"
        sha256 "b649b24395525651dd92ae6639bed4860139d3fcf18d67e106cdd1a2f1ab5f11"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-clipboard-darwin-arm64"
        sha256 "04934b231e5efc5e6d9cf0e06862c6b96438ab4c720f6e0e424a0f2890aee98f"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-darwin-amd64"
      sha256 "41ec3a93ea54fe31d10637fcd01e79ed17a7f9465db9eda17e550e3e8a4a8eea"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-mcp-darwin-amd64"
        sha256 "3c05d3785a345db6fd41192a053cd5caef2a26507bbb8249c19dbb55915d7a09"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-schedule-darwin-amd64"
        sha256 "d31207fa74e3b6fc61d0b8290ad5884667fcc2d7a034394f9425ac901fe8b479"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-memory-darwin-amd64"
        sha256 "19edb5cb0f39a1f4744d80fa9e38ab241d5ca91f839309a09273f8f681a5a711"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-clipboard-darwin-amd64"
        sha256 "2a19c2c4b0579a117f4bf031c1a5eb9a1be4fbcc09da50840b1f07b909a8efbb"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-linux-arm64"
      sha256 "42758f0d4bfdde3f518233aa173256609729de836ce4d2d7d488f71cb7ad23da"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-mcp-linux-arm64"
        sha256 "3fe5fdff5f99f21e5412ad999d341dd51fd0bc87f24c554fa876a02d41509fb1"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-schedule-linux-arm64"
        sha256 "0f1b6c2f0c14498a210b9ae2d312d692c5f0ec91055625032459eedbf521939a"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-memory-linux-arm64"
        sha256 "dfd2b6f043f2c91edf69346639756fae3128c5624f2e74289be9877a993fd123"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-clipboard-linux-arm64"
        sha256 "4fd4004ea962ecaec009ed4f1b2c1fef8c16785d463887acae52f53b32a7829b"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-linux-amd64"
      sha256 "635ab257e74c4410de78040822a6caa4b45047d18b35a4d654bbb293ff1c11c9"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-mcp-linux-amd64"
        sha256 "3a188da096a944a6774aa82c29bac3bd3173f154c34f1722c70416533b7eeeaf"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-schedule-linux-amd64"
        sha256 "18f866a361b62522c2b3e8efd90507e10efcb7b701dda18edd39ed68bd4a53d2"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-extension-memory-linux-amd64"
        sha256 "d46e9fb1d5e1ec70555b19358c59eb79f80f13efbb2e54e2d01bfc5c6f653b3f"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.9.7/kodelet-clipboard-linux-amd64"
        sha256 "e53e28779281c82a261c197accce23ac401713acc125ed0c3326757bd1d738ee"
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
