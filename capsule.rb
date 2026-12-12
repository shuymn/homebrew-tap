class Capsule < Formula
  desc 'Daemon-backed Rust prompt engine for zsh with async updates and hot-reloadable modules.'
  version '1.2.0'
  homepage 'https://github.com/shuymn/capsule'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/shuymn/capsule/releases/download/v1.2.0/capsule-v1.2.0-darwin-arm64.tar.gz.sha256'
      sha256 '6908d72be20a055a6bd19a9c559d7a345518a2747f2fe60a8400a960235ac703'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/shuymn/capsule/releases/download/v1.2.0/capsule-v1.2.0-linux-arm64.tar.gz.sha256'
      sha256 'b9c603b216376507889dbb04f05db26206552462f1ccb03fa687b64251c22b15'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/capsule/releases/download/v1.2.0/capsule-v1.2.0-linux-amd64.tar.gz.sha256'
      sha256 '53336854bb1722a00a564453e964fc876e0f68a80e80f4b82fd6638abf938734'
    end
  end

  def install
    bin.install 'capsule'
  end

  def caveats
    <<~EOS
      To activate capsule, add the following to your ~/.zshrc:
        eval "$(capsule init zsh)"

      To register the daemon, run:
        capsule daemon install

      To unregister the daemon before uninstalling, run:
        capsule daemon uninstall
    EOS
  end

  test do
    system "#{bin}/capsule", '-h'
  end
end
