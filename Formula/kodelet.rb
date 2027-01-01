class Kodelet < Formula
  desc "Lightweight agentic SWE Agent for software engineering and production operations"
  homepage "https://github.com/jingkaihe/kodelet"
  version "0.10.2"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-darwin-arm64"
      sha256 "d0fa213cbc7cf2ea943c5376867c3a0b07d9d354082962e15f530ebe2176346e"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-mcp-darwin-arm64"
        sha256 "6340cd72b95da5d5c80dbd511be70cea9f90fa01209f8f82afe5ced69783ee93"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-schedule-darwin-arm64"
        sha256 "f89805370c180d4681a3cc9f1e38eb8f7224b591ab17ff23fad018612e7634d5"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-memory-darwin-arm64"
        sha256 "4edfc15170deffccb288151b1f0a7441dc63c509514ad32b73a89452d68ec468"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-command-web-plugin-darwin-arm64"
        sha256 "9dd587d5e9fe6fd7bb82c00085ddb03b9980f3a449be448e75548a2b8afb9b6b"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-clipboard-darwin-arm64"
        sha256 "2c4e18631853c4894cc093c032810bb1bae5b3627ff5a76eba2439489aa16186"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-darwin-amd64"
      sha256 "2acfaea73962c3c83f65c906f5595ce47136e269d1f06918cb4def2072898d91"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-mcp-darwin-amd64"
        sha256 "190c12003f191bf702296ffe858a8d494f2e7a66160e500197f7e4cf6ea20ded"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-schedule-darwin-amd64"
        sha256 "ed18c3f3f6859ae64ca1372a83df0d31f1615c31d4da031ba1345d56899e3b35"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-memory-darwin-amd64"
        sha256 "6199f4e5bef3c609dbcefb65e925d8fac8c8cd6de40de09aabf176990defd3d8"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-command-web-plugin-darwin-amd64"
        sha256 "54baaba7c95346079d78215919e4a491dedf908c46dcf7fdcf47de957b09b785"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-clipboard-darwin-amd64"
        sha256 "d556cd62935ffed43299ba562a242c93ddeb444439ccd22fac4ee269f82c10f9"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-linux-arm64"
      sha256 "6065469ba81945900fc7e80f514a9351b650329c49f922851c073d1d8a0a938b"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-mcp-linux-arm64"
        sha256 "52747e2d9fc7fc4fb377eefad89bb6cdb7c36d2c2133b513c14829951de482da"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-schedule-linux-arm64"
        sha256 "2009b5e2c04af9828e70be50d5c67213ef48e4e57cb1af742fc81120ef5964ef"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-memory-linux-arm64"
        sha256 "024b8d60d8552ed91566696ec975629fc8cca4c772368bb982e178f4b69d45aa"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-command-web-plugin-linux-arm64"
        sha256 "99cfb2af68f3573321ccfd2e5eea6be0c4b12772ee37af2da0e9dc1a689eb14a"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-clipboard-linux-arm64"
        sha256 "b67ae2cecf40cd3aa5fb6e9a128f3dc9e39174a58981f13e246658a29e56f208"
      end
    else
      url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-linux-amd64"
      sha256 "90c6919ade46c83e38a60e754e69b61d92b529bdeba6e2c7317034cff70e191c"

      resource "kodelet-extension-mcp" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-mcp-linux-amd64"
        sha256 "c12893bb07c9e2705e9acf2ac1c739df6561ebc00d4b67a945d97a67e939c56c"
      end

      resource "kodelet-extension-schedule" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-schedule-linux-amd64"
        sha256 "869a0b421afbe7b0567417d81fb0534338a48cd50881e4a4fe51378c877d9d49"
      end

      resource "kodelet-extension-memory" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-extension-memory-linux-amd64"
        sha256 "8b58bb66c209d2aca63131f970a42dfe83b68f516b2932852910a914ea83e6fd"
      end

      resource "kodelet-command-web-plugin" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-command-web-plugin-linux-amd64"
        sha256 "59e20a4060601f5120bc4d9951683fac88e7ca8936ae7edcc7104f3673aa7a34"
      end

      resource "kodelet-clipboard" do
        url "https://github.com/jingkaihe/kodelet/releases/download/v0.10.2/kodelet-clipboard-linux-amd64"
        sha256 "132eaee05789a572d0a4a83e45ab10ec6f724f4d2173e1940d49d9ec6868cec9"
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
