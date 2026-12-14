class Satisfy < Formula
  desc "Simple ultra lightweight dependency manager."
  homepage "https://github.com/smarty/satisfy"
  version "v2.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-arm64.tar.gz"
      sha256 "ae3338950b6aa2a33346d88e3549f5bccd6a18699f9efb3e84377983914dc141"
    else
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-amd64.tar.gz"
      sha256 "5f4aad833b6ad2a1a2b986bb8332e86a649356197a3bfe21bc3f3b1da5bda8fe"
    end
  else
    url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_linux-amd64.tar.gz"
    sha256 "522b40630a4a72c2c9640e19a3a66f56cb3ce5458734879fd137b00c18668ce9"
  end

  # to compute sha256 on m(1) mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v2.0.2/satisfy_darwin-arm64.tar.gz" | sha256sum
  # to compute sha256 on intel mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v2.0.2/satisfy_darwin-amd64.tar.gz" | sha256sum
  def install
    bin.install "satisfy"
  end

end
