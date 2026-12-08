class CloudtrailCli < Formula
  desc "Blazing fast single purpose cli for CloudTrail log filtering"
  homepage "https://github.com/guessi/cloudtrail-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/guessi/cloudtrail-cli/releases/download/v1.11.0/cloudtrail-cli-Darwin-arm64.tar.gz"
      sha256 "5ffa3b1b02326ab81162aaa58404f3c8288ca0ad810d8ab3b10db849c8a01e7f"
    end
    on_intel do
      url "https://github.com/guessi/cloudtrail-cli/releases/download/v1.11.0/cloudtrail-cli-Darwin-x86_64.tar.gz"
      sha256 "1e6c46e48d864c437fe44073038df9ed91f03ebea541aa5af6b6f972485390f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guessi/cloudtrail-cli/releases/download/v1.11.0/cloudtrail-cli-Linux-arm64.tar.gz"
      sha256 "5326e71aa996eb57b61aa06a5f299b9e7b69f39c524f3a0c082c2b549a38ce37"
    end

    on_intel do
      url "https://github.com/guessi/cloudtrail-cli/releases/download/v1.11.0/cloudtrail-cli-Linux-x86_64.tar.gz"
      sha256 "aff5981197f2d87bd5516b470636d5750067faddc4f48baeae9ef2aac34ad8c3"
    end
  end

  def install
    bin.install "cloudtrail-cli"
  end

  def caveats
    <<~EOS
      cloudtrail-cli --help
    EOS
  end

  test do
    system "#{bin}/cloudtrail-cli", "--version"

    output = shell_output("#{bin}/cloudtrail-cli --version")
    assert_match "cloudtrail-cli version v#{version}", output
  end
end
