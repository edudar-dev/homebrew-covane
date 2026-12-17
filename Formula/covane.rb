class Covane < Formula
  desc "Static HTML coverage reports from llvm-cov exports"
  homepage "https://github.com/edudar-dev/covane"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://github.com/edudar-dev/covane/releases/download/v0.10.0/covane-0.10.0-macos-arm64.tar.gz"
      sha256 "24dcd226ad918e21a8c37d5422ee270eccfc54e783c37559da1cb2643ee76010"
    end
    on_intel do
      url "https://github.com/edudar-dev/covane/releases/download/v0.10.0/covane-0.10.0-macos-x64.tar.gz"
      sha256 "24dcd226ad918e21a8c37d5422ee270eccfc54e783c37559da1cb2643ee76010"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/covane/releases/download/v0.10.0/covane-0.10.0-linux-arm64.tar.gz"
      sha256 "a40123eb0605af43e4d56b86e1668f3b81122e16e3fd345d26012b50ab8b9738"
    end
    on_intel do
      url "https://github.com/edudar-dev/covane/releases/download/v0.10.0/covane-0.10.0-linux-x64.tar.gz"
      sha256 "0e16942f806312940b9ad1336a414bb5d24f6a88eb011659b755cb87db3dadbf"
    end
  end

  def install
    if OS.linux? && Hardware::CPU.arm?
      compatible_glibc = begin
        require "os/linux/glibc"
        ldd = Utils.popen_read("/usr/bin/ldd", "--version")
        ldd.match?(/\b(?:GNU libc|GLIBC)\b/i) &&          OS::Linux::Glibc.system_version >= Version.new("2.38")
      rescue StandardError
        false
      end
      odie "This binary requires system glibc 2.38 or later" unless compatible_glibc
    end
    if OS.linux? && Hardware::CPU.intel?
      compatible_glibc = begin
        require "os/linux/glibc"
        ldd = Utils.popen_read("/usr/bin/ldd", "--version")
        ldd.match?(/\b(?:GNU libc|GLIBC)\b/i) &&          OS::Linux::Glibc.system_version >= Version.new("2.38")
      rescue StandardError
        false
      end
      odie "This binary requires system glibc 2.38 or later" unless compatible_glibc
    end
    bin.install "covane"
  end

  test do
    assert_match "usage: covane", shell_output("#{bin}/covane --help")
  end
end
