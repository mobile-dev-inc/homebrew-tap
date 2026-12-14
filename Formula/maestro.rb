# Generated with JReleaser 1.13.1 at 2026-12-14T09:03:33.077908644Z

class Maestro < Formula
  desc "The easiest way to automate UI testing for your mobile app"
  homepage "https://maestro.mobile.dev"
  url "https://github.com/mobile-dev-inc/maestro/releases/download/cli-2.14.0/maestro.zip"
  version "2.14.0"
  sha256 "8ec4d45b57d8fe1cabac5063fba93fe8badd1b0768a01918be2c192b28b96500"
  license "Apache-2.0"

  depends_on "openjdk" => "17+"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/maestro" => "maestro"
  end

  test do
    output = shell_output("#{bin}/maestro --version")
    assert_match "2.14.0", output
  end
end
