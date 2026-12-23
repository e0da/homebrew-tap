class Tau < Formula
  include Language::Python::Virtualenv

  desc "e0da/tau flat Python monorepo tools and libraries"
  homepage "https://github.com/e0da/tau"
  url "https://github.com/e0da/tau/releases/download/tau/v0.3.0/tau-0.1.0.tar.gz"
  sha256 "08b6d8171f0f0076818b7ec64e38a63736eb9df27e01836b1b6baf6b566b9424"
  license "MIT"

  depends_on "python@3.12"

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "grimp" do
    url "https://files.pythonhosted.org/packages/f2/83/0513ead3a84244b62f75e144aeacc6a5121ca676ff6cffe8f20015dbc5fa/grimp-3.20.tar.gz"
    sha256 "f6e3052d9ce85af2d930ad5285d2ed5311ead2af1542add9f72e587ef679c25b"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/7b/f2/49de8a3ad60ecb57466235a74f9446cf644604ae187b9d8bde736ba95a62/idna-3.21.tar.gz"
    sha256 "13c8b14853c5c336eaab526f3390817e9c8fcd8fa175abdd1a7480a5c94f99cb"
  end

  resource "nats-py" do
    url "https://files.pythonhosted.org/packages/ad/81/bb848a2b1a78e65be0a1127c6b3554fb3dffd9106111a21f7a466ef032a6/nats_py-2.17.0.tar.gz"
    sha256 "d231b0915567777e283b3553dbe6b35df450c9ffaba65c8a6ca11e6a622bcc07"
  end

  resource "typeid-python" do
    url "https://files.pythonhosted.org/packages/16/bb/8672a7bf7f7feec86ea6fc8e441821011873f3c3d166798441b720a62263/typeid_python-0.3.11.tar.gz"
    sha256 "8824ddef39ad0b9316dda483781ff5b3478e72bbe7221fdc116c4a01687aa1eb"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "uuid-utils" do
    url "https://files.pythonhosted.org/packages/52/f5/3ed2797f0ecbb663d7ea1e4094c1b0de073c52fb7d68c99c8fd96d61cb5e/uuid_utils-1.3.0.tar.gz"
    sha256 "1c190a164ffaddfeb3ed5c2b01903b57330dd8857be7a63e05eda4e7c10c66b2"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/75/79/590c5f0cc7d1661195aeefccb0e342b79f4c77d368d526d028821a390332/websockets-17.4.tar.gz"
    sha256 "09d3939b70df0c8ad2da145ebd50978bccaee1d565e838b0e7921a34d38571eb"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "tau", shell_output("#{bin}/tau --version")
  end
end
