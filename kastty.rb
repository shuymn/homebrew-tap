class Kastty < Formula
  desc 'A browser-based terminal sharing tool powered by ghostty-web and Bun'
  version '0.4.1'
  homepage 'https://github.com/shuymn/kastty'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/shuymn/kastty/releases/download/v0.4.1/kastty_v0.4.1_darwin_arm64.zip'
      sha256 'dc3d3f21ba876495e5f198ae9da81cfb1dbf1d6a1e0d5f4673f3f9df7deb437e'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/kastty/releases/download/v0.4.1/kastty_v0.4.1_darwin_amd64.zip'
      sha256 'bae5695e3a514b71a94b6cffb15781b2e2ed2b6989464c0feed91a183f41260e'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/shuymn/kastty/releases/download/v0.4.1/kastty_v0.4.1_linux_arm64.tar.gz'
      sha256 'e100338e09a2e6c188cbeafcb3c85c5d1a1c15834f29c95c54fbada7dfb2723b'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/kastty/releases/download/v0.4.1/kastty_v0.4.1_linux_amd64.tar.gz'
      sha256 '0b72405c63fc9343dd0153e8dc46b4ffb9ef314df0486ac03d4d8c6b7ee4a8f0'
    end
  end

  def install
    bin.install 'kastty'
  end
end
