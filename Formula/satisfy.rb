class Satisfy < Formula
  desc "Simple ultra lightweight dependency manager."
  homepage "https://github.com/smarty/satisfy"
  version "v0.15.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-arm64.tar.gz"
      sha256 "4d050175d643a8a42b63105d3ce537b76c7825131b6c3cb73d34941c11323be2"
    else
      url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_darwin-amd64.tar.gz"
      sha256 "95f4254fb99b01f62a6af34c2078b46bddd81ba2eed873723f53a113a95cd177"
    end
  else
    url "https://github.com/smarty/satisfy/releases/download/#{version}/satisfy_linux-amd64.tar.gz"
    sha256 "222f6b63f035c2f65aba1ce07cf4e9a30507fb20e626f92052ded403b34aa47f"
  end

  # to compute sha256 on m(1) mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v0.15.0/satisfy_darwin-arm64.tar.gz" | sha256sum
  # to compute sha256 on intel mac:
  # curl -sL "https://github.com/smarty/satisfy/releases/download/v0.15.0/satisfy_darwin-amd64.tar.gz" | sha256sum
  def install
    bin.install "satisfy"
  end

end
