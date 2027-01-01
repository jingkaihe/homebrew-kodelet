class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.11.0"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-darwin-arm64"
      sha256 "71654d5a4ac765602bb809936f15afe7b77704337044a256900045d2cd0e4e0a"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-mcp-darwin-arm64"
        sha256 "342ebd43b82930f55cd93b6b4adec5e8299670be665bc78a7f9188d81a36d145"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-schedule-darwin-arm64"
        sha256 "0f6cf9752e9f0d973af0f083faa451a289d258579647444ebec4e4a354effe2b"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-memory-darwin-arm64"
        sha256 "d342a3e6ddda021bc15dcd9b31029f425171bec8fabfcb059300289a102ce5f6"
      end

      resource "kodelet-command-ui" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-command-ui-darwin-arm64"
        sha256 "c03557aa92d295fed9bd6011c96292423632593988c3bbf3ccafe9b1c85586aa"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-clipboard-darwin-arm64"
        sha256 "fa536f0326cc70a53011d8da20ac5bbff4ab54beaaf2fb32b81c36086f404a9d"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-darwin-amd64"
      sha256 "8e9d55c64157976e4fbee6c94f630abf84cc19a104e525da94ac2f71f9a30136"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-mcp-darwin-amd64"
        sha256 "772eeaa44cd48bb94b835f5c05f8660a7299aea4870c59a182aafdc1ef6b991b"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-schedule-darwin-amd64"
        sha256 "e227d995bc6ff4b4f02de72d9f35aa08a48fa980e3a4ed7f2be4b5c6fe6bf102"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-memory-darwin-amd64"
        sha256 "5eaddc58662b90f102943ac74dd8784ef4e13e943e63157f65470df6b43411f7"
      end

      resource "kodelet-command-ui" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-command-ui-darwin-amd64"
        sha256 "27f9649b205b4432c13ff6f8dbaf141611b7fcf0fe1201b48ff696d1273cc990"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-clipboard-darwin-amd64"
        sha256 "d63e5b9228da7f660cd490903992bc267e4573fd47c772b0dc0eeda353da260f"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-linux-arm64"
      sha256 "c5f6a8d4d5855aebb17cff2009e2236ee33acac69aec91eeada4c1624c6532b7"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-mcp-linux-arm64"
        sha256 "ff8af5966705b41cc2b09f4e04dabeccef48a37e5f129ff438bd6ba7e0963dba"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-schedule-linux-arm64"
        sha256 "2e63f2d24681d9e7a4b94bfde435ba3c7efaf6003dc83cd4786be8c14713cb26"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-memory-linux-arm64"
        sha256 "205abba74afb04cebecda2dbea8da74fcb83371cb8284532cda5a296bfc34596"
      end

      resource "kodelet-command-ui" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-command-ui-linux-arm64"
        sha256 "acb5c59f841b1d90bc73a4d69f1cc6b820ff2708eafef076c6795774ced11b27"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-clipboard-linux-arm64"
        sha256 "f98f1e927924115f38c2917b73073a506b0b9327a581778515cf64a999072ca1"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-linux-amd64"
      sha256 "ff387588138c5a4b557f0ef95d249986e3a69e71a94f426144144dabfd268247"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-mcp-linux-amd64"
        sha256 "3690da66bf1e9b22be24fdbabc31460144a1b5e76fd3a113594f4c0f653b4b08"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-schedule-linux-amd64"
        sha256 "c852e3ade9ccd63fe777a8a19137a637aca28cb7ed62049624e85f6c437197db"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-extension-memory-linux-amd64"
        sha256 "e8434b2e402bc6b32933459cb734778417ebba3c12cb6d8c86306040f7a419ea"
      end

      resource "kodelet-command-ui" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-command-ui-linux-amd64"
        sha256 "32ced0e25f3b55a3afa6408a8d50f01026094aa8c8fcdf822a78bd078f0b7fed"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.11.0/kodelet-clipboard-linux-amd64"
        sha256 "0df589041738f515d89c2ea77e07207152058b2aea52d3228ca7117ae5fd002c"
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
    resource("kodelet-command-ui").stage do
      bin.install Dir["kodelet-command-ui-*"].first => "kodelet-command-ui"
    end
    chmod 0755, bin/"kodelet-command-ui"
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
    assert_match "kodelet-command-ui version #{version}", shell_output("#{bin}/kodelet-command-ui --version")
    assert_match "kodelet web-plugin source", shell_output("#{bin}/kodelet web-plugin source --help")
    assert_match "kodelet panel source", shell_output("#{bin}/kodelet panel source --help")
    assert_match "kodelet-clipboard #{version}", shell_output("#{bin}/kodelet-clipboard --version")
  end
end
