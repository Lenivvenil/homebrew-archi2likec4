class Archi2likec4 < Formula
  include Language::Python::Virtualenv

  desc "Convert coArchi XML (ArchiMate) to LikeC4 .c4 files"
  homepage "https://github.com/Lenivvenil/archi2likec4"
  url "https://github.com/Lenivvenil/archi2likec4/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "436a81cf2399142ac4eaccd8a313e1cc8b8e82891327dbc6462883f4e50dec22"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"archi2likec4", "--version"
  end
end
