class Portn < Formula
  desc "Ve qué escucha en tus puertos y mátalo al instante"
  homepage "https://github.com/brssimple/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/brssimple/homebrew-tap/releases/download/v0.1.0/portn-darwin-arm64.tar.gz"
      sha256 "3f255aefcddaef7a8a248d0fdd3730ebda2e0ecbae6cd2a11cbf1603fde45c39"
    end
    on_intel do
      url "https://github.com/brssimple/homebrew-tap/releases/download/v0.1.0/portn-darwin-amd64.tar.gz"
      sha256 "786644e717af1719750841b9f9e9a0b546b15a49a16d310ff7786f77bf8af815"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brssimple/homebrew-tap/releases/download/v0.1.0/portn-linux-arm64.tar.gz"
      sha256 "584a6f9b716ce90920a5e3602542ff0a32c6f447fc4dea7d377f5da6d3162744"
    end
    on_intel do
      url "https://github.com/brssimple/homebrew-tap/releases/download/v0.1.0/portn-linux-amd64.tar.gz"
      sha256 "4638779d36124b92a8ba252595dc9bdd485d11891e7674f61331c63a4e459753"
    end
  end

  def install
    bin.install "portn"
  end

  test do
    assert_match "portn", shell_output("#{bin}/portn --version")
  end
end
