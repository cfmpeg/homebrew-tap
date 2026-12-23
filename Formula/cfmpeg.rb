class Cfmpeg < Formula
  desc "Cloud ffmpeg CLI that runs ffmpeg jobs on remote containers"
  homepage "https://github.com/cfmpeg/cfmpeg-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.3.0/cfmpeg-darwin-arm64.tar.gz"
      sha256 "4994b61ef29f9d4cb8cc7a88f93fdb5ba64f5643f13106e6138bb1603fefcbe0"
    else
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.3.0/cfmpeg-darwin-x64.tar.gz"
      sha256 "3482b80f36c0e967ab4ab5540680a687466b18e60c368c5be8ba6ad3e2095af5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.3.0/cfmpeg-linux-arm64.tar.gz"
      sha256 "c4f0573d662480c1af841ab748d5b37ba829faadc5f9431349b0a61dd845dac5"
    else
      url "https://github.com/cfmpeg/cfmpeg-cli/releases/download/v0.3.0/cfmpeg-linux-x64.tar.gz"
      sha256 "946313283c14ff402bf8fe3850047a96147327f6f1ceeed52e4a604eef1e49ac"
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
