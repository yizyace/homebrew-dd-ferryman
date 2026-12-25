class DdFerryman < Formula
  desc "Local DNS + HTTPS for .test domains on macOS"
  homepage "https://github.com/yizyace/dd_ferryman"
  version "0.2.0"
  license "Apache-2.0"

  release = "https://github.com/yizyace/dd_ferryman/releases/download/v#{version}"
  url "#{release}/dd-ferryman-#{version}-universal-apple-darwin.tar.gz"
  sha256 "0aff64459e1932fd5a2127d9dc484288bee4442b930eae957c23cbdc7af729af"

  # The same program, packed the way Homebrew stores it. Without this, Homebrew
  # insists on a recent Xcode, although there is nothing to compile.
  bottle do
    root_url release
    sha256 cellar: :any_skip_relocation, all: "5e6a8a2b161656b487f14c599e6a58eb6437bef905734c96d2988b6ed39a5719"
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
