# typed: false
# frozen_string_literal: true

class Kage < Formula
  desc "Cross-platform terminal media client for Emby / Jellyfin (MPV + Heartbeat Sync)"
  homepage "https://github.com/toSuite/kage"
  version "0.1.0"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/toSuite/kage/releases/download/v0.1.0/kage_0.1.0_darwin_amd64.tar.gz"
      sha256 "9fcfb5f982cf857e482c16ea2bbee92be3541ac0e5450f6a86e21a7c72f01770"

      def install
        bin.install "kage"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/toSuite/kage/releases/download/v0.1.0/kage_0.1.0_darwin_arm64.tar.gz"
      sha256 "e4900f2a838e3660d1755d8dc34ea1861fa8337c8ad8234811a374afe60ead14"

      def install
        bin.install "kage"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/toSuite/kage/releases/download/v0.1.0/kage_0.1.0_linux_amd64.tar.gz"
      sha256 "60a743e1fb28850ca63a60a41f6c78895f4f528f342d975dc0cd8fccd80b0975"

      def install
        bin.install "kage"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/toSuite/kage/releases/download/v0.1.0/kage_0.1.0_linux_arm64.tar.gz"
      sha256 "86f36991a10204788d1e7a1c0fd1e0272b0a772e3c1f84fd530a99d6f74634c8"

      def install
        bin.install "kage"
      end
    end
  end

  test do
    system "#{bin}/kage", "--version"
  end
end
