# Homebrew Kodelet

This is the official Homebrew tap for [Kodelet](https://github.com/jingkaihe/kodelet), a lightweight agentic SWE Agent for software engineering and production operations.

## Installation

```bash
# Add the tap
brew tap jingkaihe/kodelet

# Install kodelet
brew install kodelet
```

Or install directly:

```bash
brew install jingkaihe/kodelet/kodelet
```

The formula includes the native `kodelet-extension-mcp` helper for MCP server integration on macOS and Linux (Intel/AMD and ARM64). Kodelet discovers it automatically on PATH; no separate installation is needed. Verify discovery with:

```bash
kodelet extension inspect mcp
```

It also includes the `kodelet-extension-schedule` extension, which lets agents run instructions on recurring schedules; each run starts a new conversation. Kodelet discovers it on PATH, but schedules only start while `kodelet-extension-schedule daemon` is running, so keep the daemon running with launchd or systemd as described in the [schedule extension guide](https://github.com/jingkaihe/kodelet/blob/main/extensions/schedule/README.md#keep-it-running), using the path that `command -v kodelet-extension-schedule` prints. Verify discovery with:

```bash
kodelet extension inspect schedule
```

The bundled [memory extension](https://github.com/jingkaihe/kodelet/blob/main/extensions/memory/README.md) lets agents search and query saved conversations. Kodelet discovers it automatically on PATH; verify discovery with:

```bash
kodelet extension inspect memory
```

It also includes `kodelet-command-ui`, which provides the `source` and `check` commands of `kodelet web-plugin` for building [Web UI plugins](https://github.com/jingkaihe/kodelet/blob/main/docs/web-plugins/README.md) and of `kodelet panel` for building [project panels](https://github.com/jingkaihe/kodelet/blob/main/docs/MANUAL.md#panels). `check` needs Chrome or Chromium. Verify it with:

```bash
kodelet web-plugin source --help
kodelet panel source --help
```

It also includes the `kodelet-clipboard` helper, which lets `kodelet chat` paste clipboard images, and on macOS files copied in Finder, with `Ctrl+V` when using a local runner. Normal terminal text paste does not need it. Verify the helper with:

```bash
kodelet-clipboard --version
```

For TUI dictation and live voice, install the optional audio helper:

```bash
brew install jingkaihe/kodelet/kodelet-audio
```

Homebrew installs the required audio libraries. macOS binaries require Apple Silicon, macOS 15 or later, and Homebrew's standard installation prefix; build from source on Intel Macs. Allow microphone access for your terminal, and enable transcription or realtime voice in Kodelet's server configuration.

## Updating

To update to the latest version:

```bash
brew update
brew upgrade kodelet
```

## Usage

After installation, you can use kodelet:

```bash
kodelet --help
kodelet run "your query here"
kodelet chat  # Interactive mode
```

## About

This tap is automatically maintained. The formula is updated whenever a new release is published to the main [kodelet repository](https://github.com/jingkaihe/kodelet).

For more information about kodelet, visit: https://github.com/jingkaihe/kodelet
