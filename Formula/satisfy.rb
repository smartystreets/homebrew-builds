class Satisfy < Formula
  desc "Simple ultra lightweight dependency manager."
  homepage "https://github.com/smarty/satisfy"
  version "v0.14.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-arm64.tar.gz"
      sha256 "65a62abba3d8076d7049cc5a308e531098ebc24cf21f5032cc94e18bc5dc2bc4"
    else
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-amd64.tar.gz"
      sha256 "cbdf797874d1b028029075083c19b040e52dd362b32c03d83c543e66245a27fc"
    end
  else
    url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_linux-amd64.tar.gz"
    sha256 "e5c94261e9282ad0a74040ba15b496277d84a20e2e1a750303087dbde3fce3f6"
  end

  # to compute sha256 on m(1) mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v0.14.2/satisfy_darwin-arm64.tar.gz" | sha256sum
  # to compute sha256 on intel mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v0.14.2/satisfy_darwin-amd64.tar.gz" | sha256sum
  def install
    bin.install "satisfy"
  end

end
