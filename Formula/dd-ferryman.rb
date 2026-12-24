class DdFerryman < Formula
  desc "Local DNS + HTTPS for .test domains on macOS"
  homepage "https://github.com/yizyace/dd_ferryman"
  version "0.1.1"
  license "Apache-2.0"

  url "https://github.com/yizyace/dd_ferryman/releases/download/v#{version}/dd-ferryman-#{version}-universal-apple-darwin.tar.gz"
  sha256 "e7aa9543cd8a39834f4037651a12e02db61ca4c15465aa45266aa7d9f7b17c6b"

  depends_on :macos

  def install
    bin.install "dd-ferryman"
  end

  def caveats
    <<~EOS
      The first time, and when coming from 0.1, set everything up once:
        sudo dd-ferryman install

      After any other upgrade, switch to the new version without sudo:
        dd-ferryman install
    EOS
  end

  test do
    assert_match "dd-ferryman", shell_output("#{bin}/dd-ferryman --help")
  end
end
