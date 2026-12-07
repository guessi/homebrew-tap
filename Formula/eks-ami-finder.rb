class EksAmiFinder < Formula
  desc "Retrieve Amazon EKS AMI with filters"
  homepage "https://github.com/guessi/eks-ami-finder"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/guessi/eks-ami-finder/releases/download/v1.19.0/eks-ami-finder-Darwin-arm64.tar.gz"
      sha256 "0edf3f00080451fadb3aa41ad846d0e196194f4c4a2b2fc18f8b1bf69e451556"
    end
    on_intel do
      url "https://github.com/guessi/eks-ami-finder/releases/download/v1.19.0/eks-ami-finder-Darwin-x86_64.tar.gz"
      sha256 "acbefc5b9dbff158c1997ac385f174d18e74f20a479c0c3392965f6424575dee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guessi/eks-ami-finder/releases/download/v1.19.0/eks-ami-finder-Linux-arm64.tar.gz"
      sha256 "523438477be922965fcff471e4d271e31046ce293322313884a81685e58603d3"
    end

    on_intel do
      url "https://github.com/guessi/eks-ami-finder/releases/download/v1.19.0/eks-ami-finder-Linux-x86_64.tar.gz"
      sha256 "36dcb9d19c0d2b4221f423ec28ab3dd754204d10ba809a9e4d5e18a3cc88f7f3"
    end
  end

  def install
    bin.install "eks-ami-finder"
  end

  def caveats
    <<~EOS
      eks-ami-finder --help
    EOS
  end

  test do
    system "#{bin}/eks-ami-finder", "--version"

    output = shell_output("#{bin}/eks-ami-finder --version")
    assert_match "eks-ami-finder version v#{version}", output
  end
end
