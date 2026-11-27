# Generated with JReleaser 1.13.1 at 2026-11-27T09:21:28.030256548Z

class Maestro < Formula
  desc "The easiest way to automate UI testing for your mobile app"
  homepage "https://maestro.mobile.dev"
  url "https://github.com/mobile-dev-inc/maestro/releases/download/cli-2.13.0/maestro.zip"
  version "2.13.0"
  sha256 "ccc536679ed35e3a84b7e9e5c364f2371204c291fb331fec8c00e3e496dda5ff"
  license "Apache-2.0"

  depends_on "openjdk" => "17+"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/maestro" => "maestro"
  end

  test do
    output = shell_output("#{bin}/maestro --version")
    assert_match "2.13.0", output
  end
end
