class Ejson < Formula
  desc "Small library to manage encrypted secrets using asymmetric encryption"
  homepage "https://github.com/Shopify/ejson"
  version "1.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shopify/ejson/releases/download/v#{version}/ejson_#{version}_darwin_arm64.tar.gz"
      sha256 "ae57f766c4b89e357f13955d71e45ad7fd4936e02b8802ce6b2cc50605f077dd"
    end
    on_intel do
      url "https://github.com/Shopify/ejson/releases/download/v#{version}/ejson_#{version}_darwin_amd64.tar.gz"
      sha256 "f21143429b11f11a7c645f5faac6f7dba9c61a4c578c0034ccea05478289f5b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shopify/ejson/releases/download/v#{version}/ejson_#{version}_linux_arm64.tar.gz"
      sha256 "9bdd80330d03fd47c36154d6dde03a48d2db5bfab44d1d31bf6c1417d84270e1"
    end
    on_intel do
      url "https://github.com/Shopify/ejson/releases/download/v#{version}/ejson_#{version}_linux_amd64.tar.gz"
      sha256 "e8d6bd147369f6c1340fb1b8ca8161cfde8a29533aed00b991f5f5a203fcb04c"
    end
  end

  def install
    bin.install "ejson"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ejson --version")
  end
end
