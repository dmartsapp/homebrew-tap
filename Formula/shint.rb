# Written by shint's release workflow for each release
# (.github/scripts/homebrew-formula.py in dmartsapp/shint): change that, not this.
class Shint < Formula
  desc "Network checks in one command: ping, ports, web, DNS, TLS and more"
  homepage "https://shint.dmarts.app/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.1/shint.darwin.arm64"
      sha256 "0f9ef158d201d55c031e12d73b0ee86c8925f9a6de9d7ff3c755bff1d228ffda"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.1/shint.darwin.amd64"
      sha256 "9eab221d45e2970d8779b433d1dcf45aa84273dfa956b07346ff20272b546263"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.1/shint.linux.arm64"
      sha256 "02faecdf8ae9ca87b82ee5c6c2227302af635c038405380002ec43e4f5283e36"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.1/shint.linux.amd64"
      sha256 "00edef5292e01a0474c1ce9c33b218f86bc62d858323ea3bfd9f46f698c56d2e"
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
