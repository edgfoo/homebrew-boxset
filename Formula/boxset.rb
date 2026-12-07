class Boxset < Formula
  desc "Prepare video for the web"
  homepage "https://github.com/edgfoo/boxset"
  license any_of: ["MIT", "Apache-2.0"]

  if Hardware::CPU.arm?
    url "https://github.com/edgfoo/boxset/releases/download/v0.7.1/boxset-v0.7.1-aarch64-apple-darwin.tar.gz"
    sha256 "e7d6051ad4c358f3a0758db8bd9376b51bbe51b3703938eb1724aed32ebc5f78"
  else
    url "https://github.com/edgfoo/boxset/releases/download/v0.7.1/boxset-v0.7.1-x86_64-apple-darwin.tar.gz"
    sha256 "148cd162f36bf4e3f060315dbff7e889c69e9aca4dfaa7713ceae1462919acaf"
  end

  # boxset needs ffmpeg >= 7.0, enforced at runtime against MIN_FFMPEG_VERSION
  # in src/command.rs. Homebrew has no minimum-version syntax.
  depends_on "ffmpeg"
  depends_on :macos

  def install
    bin.install "boxset"
  end

  test do
    assert_match "boxset #{version}", shell_output("#{bin}/boxset --version")
  end
end
