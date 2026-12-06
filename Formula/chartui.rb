class Chartui < Formula
  desc "Live Binance USDT-M futures charts, indicators and alerts in the terminal"
  homepage "https://github.com/eerkan/chartui"
  url "https://github.com/eerkan/chartui/archive/f17eeba53cc9f98ab143db3d5acb31e8e0c120edcde5e4d9b90c310ae86e325a.tar.gz"
  version "0.15.0"
  sha256 "6318b2f639c7737ace8ed32610a35cad606a51e70ce64e556e39b4939c61a62b"

  bottle do
    root_url "https://github.com/eerkan/homebrew-chartui/releases/download/chartui-0.15.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "605101681d6c318f0b1ebec3c5f9780122f9bc95972ad016f8ca139f7b3a50cd"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a0866df54bc225ce30d18279ab9c0f9bad08d5451d173d4b93d837b1b7b765ff"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "670d8a46575c2dce36e87a68ca15fb5f37d26cb9c6a6cf28c904d1d76eb92802"
    sha256 cellar: :any,                 arm64_linux:       "96794bb10f69ef1d7cbd02bb2d53079725f3586793e78f3f3fb488f8937f9751"
    sha256 cellar: :any,                 x86_64_linux:      "10d9f8e49fe711fa7655ac155aff7743d0988ae96236bd9cd78c48716aa50a03"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "chartui #{version}", shell_output("#{bin}/chartui --version")
  end
end
