class EksNodeDiagnostic < Formula
  desc "Friendly NodeDiagnostic generator with no Python/SDK required"
  homepage "https://github.com/guessi/eks-node-diagnostic"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/guessi/eks-node-diagnostic/releases/download/v1.15.0/eks-node-diagnostic-Darwin-arm64.tar.gz"
      sha256 "edb2d9951edc25639782e85a187ce8e96d19848607854458a81ecd0e1dd2c15e"
    end
    on_intel do
      url "https://github.com/guessi/eks-node-diagnostic/releases/download/v1.15.0/eks-node-diagnostic-Darwin-x86_64.tar.gz"
      sha256 "44dd47a181724e6704fc37791a17f89ca82ac9071c7783a755322903bbb02cc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guessi/eks-node-diagnostic/releases/download/v1.15.0/eks-node-diagnostic-Linux-arm64.tar.gz"
      sha256 "e7f48df8cae5df2237f65993feeda20f6bd54a07725ce819af028bf614960d5c"
    end

    on_intel do
      url "https://github.com/guessi/eks-node-diagnostic/releases/download/v1.15.0/eks-node-diagnostic-Linux-x86_64.tar.gz"
      sha256 "0430aca8f86212c6d9677049ed08a78f39503b056119b5d488df20659960dea4"
    end
  end

  def install
    bin.install "eks-node-diagnostic"
  end

  def caveats
    <<~EOS
      eks-node-diagnostic --help
    EOS
  end

  test do
    system "#{bin}/eks-node-diagnostic", "--version"

    output = shell_output("#{bin}/eks-node-diagnostic --version")
    assert_match "eks-node-diagnostic version v#{version}", output
  end
end
