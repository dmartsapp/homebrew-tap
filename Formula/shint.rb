# Written by shint's release workflow for each release
# (.github/scripts/homebrew-formula.py in dmartsapp/shint): change that, not this.
class Shint < Formula
  desc "Network checks in one command: ping, ports, web, DNS, TLS and more"
  homepage "https://shint.dmarts.app/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.2/shint.darwin.arm64"
      sha256 "e06e67a03fd9d1aa68ffea7c29cb28bfea90e2a558bb071be4c66e7969c06b80"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.2/shint.darwin.amd64"
      sha256 "7f87975f0d2a5a72e83ca5dda7d44df5f8be54dee57cc04f893519426261d697"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.2/shint.linux.arm64"
      sha256 "4454ceb5f2d4f39cf02691339569d3c34b226bb6b469941a70e74ce76cafa60d"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.5.2/shint.linux.amd64"
      sha256 "c622f14dfc2f336fe3df98903eb7b39c7ad98784ada77529645eb0e62c17be8e"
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
