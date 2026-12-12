# Written by shint's release workflow for each release
# (.github/scripts/homebrew-formula.py in dmartsapp/shint): change that, not this.
class Shint < Formula
  desc "Network checks in one command: ping, ports, web, DNS, TLS and more"
  homepage "https://shint.dmarts.app/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.4.0/shint.darwin.arm64"
      sha256 "53aefe2e8985a995d527f5bf2b71bfd3155accd35f72a15179f80ae976c15064"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.4.0/shint.darwin.amd64"
      sha256 "b662c842d621e7c159a7dfe5391238a8f852b67a0e9105e3760061d2caae61e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmartsapp/shint/releases/download/v4.4.0/shint.linux.arm64"
      sha256 "2180744443f97ff32b520e1c3d8a81495c2b1116c7a3bbc089d66268adca16c9"
    end
    on_intel do
      url "https://github.com/dmartsapp/shint/releases/download/v4.4.0/shint.linux.amd64"
      sha256 "60c5ab374b4634240b5df16df9d40b0ad127d75ec78d2312823a1b3b3c76d288"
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
