# Generated with JReleaser 1.13.1 at 2026-11-02T08:03:15.527702248Z

class Maestro < Formula
  desc "The easiest way to automate UI testing for your mobile app"
  homepage "https://maestro.mobile.dev"
  url "https://github.com/mobile-dev-inc/maestro/releases/download/cli-2.12.1/maestro.zip"
  version "2.12.1"
  sha256 "54dbb0716425626604973cbb374c585ca30272375d9ce15177a1152765ddd9d7"
  license "Apache-2.0"

  depends_on "openjdk" => "17+"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/maestro" => "maestro"
  end

  test do
    output = shell_output("#{bin}/maestro --version")
    assert_match "2.12.1", output
  end
end
