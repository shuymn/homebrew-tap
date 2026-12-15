class Capsule < Formula
  desc 'Daemon-backed Rust prompt engine for zsh with async updates and hot-reloadable modules.'
  version '1.3.1'
  homepage 'https://github.com/shuymn/capsule'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/shuymn/capsule/releases/download/v1.3.1/capsule-v1.3.1-darwin-arm64.tar.gz.sha256'
      sha256 '273b21353c8ec6c58ef757ccae67acd8e8ce60dc9645a520aaea2ece78af4b8d'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/shuymn/capsule/releases/download/v1.3.1/capsule-v1.3.1-linux-arm64.tar.gz.sha256'
      sha256 '80f0f0fb82378b955dc4fe94710ffd7879cb80058089a45590d2ee122ef40974'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/shuymn/capsule/releases/download/v1.3.1/capsule-v1.3.1-linux-amd64.tar.gz.sha256'
      sha256 'f71b2d1425e93fff8152a052a5e9a291d48bec851e6961e6bbe14e877594db49'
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
