class EksManagedNodeGroups < Formula
  desc "Managed Amazon EKS node group made easy"
  homepage "https://github.com/guessi/eks-managed-node-groups"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/guessi/eks-managed-node-groups/releases/download/v1.10.0/eks-managed-node-groups-Darwin-arm64.tar.gz"
      sha256 "da76c79b7b722eacff31d5fde57358cd161e08cba55e1a42b88c022aa7a65e52"
    end
    on_intel do
      url "https://github.com/guessi/eks-managed-node-groups/releases/download/v1.10.0/eks-managed-node-groups-Darwin-x86_64.tar.gz"
      sha256 "fe0b765b0227c861417a2b41998e36ad2d7e9fbaf16967f139a75153f6f4db35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guessi/eks-managed-node-groups/releases/download/v1.10.0/eks-managed-node-groups-Linux-arm64.tar.gz"
      sha256 "bf2593c1c1e36ccf9d1982379b2f4fd23bbb58f97af5f3d4ea13f24b3d9f4091"
    end

    on_intel do
      url "https://github.com/guessi/eks-managed-node-groups/releases/download/v1.10.0/eks-managed-node-groups-Linux-x86_64.tar.gz"
      sha256 "669d625ae9e64de9451ca515caca985b27460046a6ed9644edc78d4b62f2c338"
    end
  end

  def install
    bin.install "eks-managed-node-groups"
  end

  def caveats
    <<~EOS
      eks-managed-node-groups --help
    EOS
  end

  test do
    system "#{bin}/eks-managed-node-groups", "--version"

    output = shell_output("#{bin}/eks-managed-node-groups --version")
    assert_match "eks-managed-node-groups version v#{version}", output
  end
end
