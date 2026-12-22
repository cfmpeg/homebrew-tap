class Cfmpeg < Formula
  desc "Cloud ffmpeg CLI that runs ffmpeg jobs on remote containers"
  homepage "https://github.com/cfmpeg/cfmpeg-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.2.0/cfmpeg-darwin-arm64.tar.gz"
      sha256 "922408e612e8e7b6d5255ca699b20a0d54f4f683a84aaec8c82f006f65a73ef4"
    else
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.2.0/cfmpeg-darwin-x64.tar.gz"
      sha256 "4b8c16d87f150784b25e9e02f61ca7e5e99f84bbf04ae77f605779477afe2cd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.2.0/cfmpeg-linux-arm64.tar.gz"
      sha256 "e9c45d2097269a57aa1f43b4393689c93ad995a1e9201d81dcd415847bec7e7b"
    else
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.2.0/cfmpeg-linux-x64.tar.gz"
      sha256 "ba75020ff59b048372a5e4158bcd2e6da0b22abc0c6c13c5e8f461de27f4682d"
    end
  end

  def install
    bin.install "bin/cfmpeg"
    libexec.install "libexec/ffmpeg"
    doc.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cfmpeg --version")
    assert_predicate libexec/"ffmpeg", :exist?
    assert_predicate doc/"licenses/ffmpeg/COPYING.LGPLv2.1", :exist?
  end
end
