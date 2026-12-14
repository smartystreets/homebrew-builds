class Satisfy < Formula
  desc "Simple ultra lightweight dependency manager."
  homepage "https://github.com/smarty/satisfy"
  version "v2.0.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-arm64.tar.gz"
      sha256 "c6617026d1f5df5d89f7072604e13d88dd68e2354b80ad6f8c584d4ea476309d"
    else
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-amd64.tar.gz"
      sha256 "aedcbba2c21969516197ad1b601fb0f628f69943cb7c07ed672ff84bf04ada2d"
    end
  else
    url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_linux-amd64.tar.gz"
    sha256 "e92ea839ef6d9f7a9f529918a235448b9b86240f2476f159a2eef3d2d97cccb9"
  end

  # to compute sha256 on m(1) mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v2.0.3/satisfy_darwin-arm64.tar.gz" | sha256sum
  # to compute sha256 on intel mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v2.0.3/satisfy_darwin-amd64.tar.gz" | sha256sum
  def install
    bin.install "satisfy"
  end

end
