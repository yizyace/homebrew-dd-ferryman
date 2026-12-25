class DdFerryman < Formula
  desc "Local DNS + HTTPS for .test domains on macOS"
  homepage "https://github.com/yizyace/dd_ferryman"
  version "0.3.0"
  license "Apache-2.0"

  release = "https://github.com/yizyace/dd_ferryman/releases/download/v#{version}"
  url "#{release}/dd-ferryman-#{version}-universal-apple-darwin.tar.gz"
  sha256 "1552f4b63684d253aaa6c67d44b89a1d21ca842ad2eda020b2b38cf412359381"

  # The same program, packed the way Homebrew stores it. Without this, Homebrew
  # insists on a recent Xcode, although there is nothing to compile.
  bottle do
    root_url release
    sha256 cellar: :any_skip_relocation, all: "10412be930eb8f13150acd1d98830259c5d882ced49b143a9d271e996553627c"
  end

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
