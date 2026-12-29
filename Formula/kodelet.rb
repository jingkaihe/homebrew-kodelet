class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.10.0"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-darwin-arm64"
      sha256 "abfade55cacd09e057bbfcd9f35da3423c78a0537cb49f483956fe7ae6eed1d5"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-mcp-darwin-arm64"
        sha256 "ecc944b79fdb96db6be73e72ee613871bc5547f8707b63d7ebd26a5a6d5c7b1a"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-schedule-darwin-arm64"
        sha256 "3fe8f53fe17405937b992774b9786db99394449eb1cff7feae59485fe7d09517"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-memory-darwin-arm64"
        sha256 "9402c154e80bbac8d4c76ce83403db45ede87d3d4cf33579033556ba8372fff3"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-clipboard-darwin-arm64"
        sha256 "dc63b10036cb72363c550154c5ff48bc49d4d4c1db05ae0f5948de58615e1fc3"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-darwin-amd64"
      sha256 "55a316cccd6761afdbd63cdd309fcba676c96790230ef3a614079098c8c77cb2"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-mcp-darwin-amd64"
        sha256 "700e857b8741a5e6574fbfb4f7ad1d143414bd00214ae89359892c0d732ec5d5"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-schedule-darwin-amd64"
        sha256 "c0aadfb0563743bd43f58c5867f03c78e08b0ec8db60970175346fa11b794626"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-memory-darwin-amd64"
        sha256 "f02df5b1c5ce7b4d308bc2e1e12911c650902458e59e4b656e7dabce39807068"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-clipboard-darwin-amd64"
        sha256 "689cea1d44096f0335cb75de6d472ec05eb52753a3fc5dc2fecda379310c9fb3"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-linux-arm64"
      sha256 "9dce1c9777bf6ed574af772ebefa681f1dcfc8f976bc09361768d25f19843d72"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-mcp-linux-arm64"
        sha256 "01d225241ec7262b75f3052f97ffc5e9a86390ca242784f1b57cebc06313d784"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-schedule-linux-arm64"
        sha256 "aea879fb41d1980c6f9c0f2c07f2959dfcca14ac96920eb98e931b70b9b313ce"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-memory-linux-arm64"
        sha256 "146e6557348a9e46fc91d871d58cd45ff93463d9b372f4c4fb938946cdb31f65"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-clipboard-linux-arm64"
        sha256 "44b8b2390ae3b1d9cfdf4578b429e093967d4b54e5c4bd445791bc7a3593d482"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-linux-amd64"
      sha256 "ab5eb390b5f1b4feefab2da292f5cc7f44797141a815105a7aa558c65d5cbfe0"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-mcp-linux-amd64"
        sha256 "20a9a05fa7b1a3eca5c95db0c6955a68ac3ceadd112d7b267e413bc033048015"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-schedule-linux-amd64"
        sha256 "e54dbe3ca75b3136513a8cc002805190de7cc6507e508c82fee62efbb078af9b"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-extension-memory-linux-amd64"
        sha256 "91db127b51011bb4167775b95c1dde7a6229ae149c4ded05840741d1b16eafeb"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.0/kodelet-clipboard-linux-amd64"
        sha256 "d5d4d341518fe1023c2be91886a266658257de90f928db1261b7ed3a86c11f3c"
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
