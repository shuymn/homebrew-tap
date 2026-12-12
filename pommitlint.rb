class Pommitlint < Formula
  desc 'Single-binary commit message linter compatible with @commitlint/config-conventional. No Node.js required.'
  version '2.0.5'
  homepage 'https://github.com/shuymn/pommitlint'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/shuymn/pommitlint/releases/download/v2.0.5/pommitlint_v2.0.5_darwin_arm64.tar.gz'
      sha256 '7b8b89cd21881ce2c807bd1d6375c50d91ff715d193cc86282e1f765987d8b50'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/pommitlint/releases/download/v2.0.5/pommitlint_v2.0.5_darwin_amd64.tar.gz'
      sha256 '5225a1878f9025cf6b39d3ba650629ef253b6b0a5a330863bdcbc755831d5553'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/shuymn/pommitlint/releases/download/v2.0.5/pommitlint_v2.0.5_linux_arm64.tar.gz'
      sha256 'b4e202e6f0bdef6084a2a49eee4ae71e4a9bffa2aeb52cafbaf185a6501540e3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/pommitlint/releases/download/v2.0.5/pommitlint_v2.0.5_linux_amd64.tar.gz'
      sha256 'aef35f06a74af87694b5cb54c81df3ebd9a021dd6f84de8a7ffd3633873a757f'
    end
  end

  def install
    bin.install 'pommitlint'
  end

  test do
    system "#{bin}/pommitlint", '-h'
  end
end
