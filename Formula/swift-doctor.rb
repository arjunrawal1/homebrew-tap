class SwiftDoctor < Formula
  desc "Local, offline-by-default 6-pillar health diagnostic CLI for Swift and Xcode"
  homepage "https://github.com/arjunrawal1/swift-doctor"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/arjunrawal1/swift-doctor/releases/download/v0.1.0/swift-doctor-macos-universal.tar.gz"
    sha256 "5feebd35d4aeab1c4d1e0473c8936d9e075f34c5686173c554d5c900bc294643"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/arjunrawal1/swift-doctor/releases/download/v0.1.0/swift-doctor-linux-x86_64.tar.gz"
      sha256 "2272c6079303c01b9e3bc60791d06ae051995a1894c51f561ff77fa9c6237559"
    elsif Hardware::CPU.arm?
      url "https://github.com/arjunrawal1/swift-doctor/releases/download/v0.1.0/swift-doctor-linux-aarch64.tar.gz"
      sha256 "ba978fa9471a7074449e990a1a48e0014eb9b3d9ee3681ba5c6f7cd5e36db7e0"
    end
  end

  def install
    bin.install "swift-doctor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swift-doctor --version")
    rules_output = shell_output("#{bin}/swift-doctor rules list --no-color")
    assert_match "build/third-party-source", rules_output
    assert_match "security/hardcoded-secret", rules_output
  end
end
