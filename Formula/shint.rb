# Written by shint's release workflow for each release
# (.github/scripts/homebrew-formula.py in dmartsapp/shint): change that, not this.
class Shint < Formula
  desc "Network checks in one command: ping, ports, web, DNS, TLS and more"
  homepage "https://shint.dmarts.app/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.0/shint.darwin.arm64"
      sha256 "637dbc7f30d9ab7648dc46c97944690638d16275c929ff04629d1cd90d5e5f47"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.0/shint.darwin.amd64"
      sha256 "9b7dc75ae97013bdcc406ba66a24a0bf5daa5514a8f2139757746f40948f4c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.0/shint.linux.arm64"
      sha256 "29f75779dcda42e9e62cced2b1061b23b4e534739714d1887a50a9341c3025a2"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.0/shint.linux.amd64"
      sha256 "055113426d1fdffab405e51c99ca3a653fd202211bdfa500408bafa5267133a1"
    end
  end

  def install
    binary = Dir["shint.*"].first # the release's file, as it was downloaded
    chmod 0755, binary
    bin.install binary => "shint"
    generate_completions_from_executable(bin/"shint", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shint --version")
    assert_match "hosts=2", shell_output("#{bin}/shint cidr 192.0.2.0/30")
  end
end
