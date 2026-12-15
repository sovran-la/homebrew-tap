class SovranJira < Formula
  desc "Jira Cloud issues for MCP clients, set up with one command"
  homepage "https://github.com/sovran-la/jira"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sovran-la/jira/releases/download/v0.2.0/sovran_jira-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "5b77fdf5cbf38fd5fb454e9f01f3855ddcad142414b9fb76a782144c6d23ce16"
    end
    on_intel do
      url "https://github.com/sovran-la/jira/releases/download/v0.2.0/sovran_jira-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "9410f5a69f4e91a4389b59013e7f6311209bd2a163425eaf5f5daba2a7def4cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sovran-la/jira/releases/download/v0.2.0/sovran_jira-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c006248e49eb9eca6c7cf02348379c9d0c99e875b9cadde279cc463e6adaffe1"
    end
    on_intel do
      url "https://github.com/sovran-la/jira/releases/download/v0.2.0/sovran_jira-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd410f25c4562c41fb748e644335cccf576ff7adfb6f3d5cedd8d90f64a8d338"
    end
  end

  def install
    bin.install "sovran_jira"
  end

  def caveats
    <<~EOS
      To set up Jira and add sovran_jira to your MCP clients, run:
        sovran_jira install
    EOS
  end

  test do
    assert_match "install", shell_output("#{bin}/sovran_jira --help")
  end
end
