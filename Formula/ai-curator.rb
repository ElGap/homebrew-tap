class AiCurator < Formula
  desc "Privacy-first dataset curation for LLM fine-tuning"
  homepage "https://github.com/elgap/ai-curator"
  version "0.4.0"
  license "MIT"
  
  on_macos do
    on_arm do
      url "https://github.com/elgap/ai-curator/releases/download/v#{version}/curator-#{version}-darwin-arm64"
      sha256 "DARWIN_ARM64_SHA256_PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/elgap/ai-curator/releases/download/v#{version}/curator-#{version}-darwin-x64"
      sha256 "DARWIN_X64_SHA256_PLACEHOLDER"
    end
  end
  
  on_linux do
    url "https://github.com/elgap/ai-curator/releases/download/v#{version}/curator-#{version}-linux-x64"
    sha256 "LINUX_X64_SHA256_PLACEHOLDER"
  end
  
  def install
    bin.install "curator-#{version}-#{OS.kernel_name.downcase}-#{Hardware::CPU.arch}" => "curator"
  end
  
  def caveats
    <<~EOS
      AI Curator has been installed!
      
      To get started:
        curator
      
      This will start the server on http://localhost:3333
      
      For more options:
        curator --help
      
      Data is stored in ~/.curator/ by default.
      Set AI_CURATOR_DATA_DIR to change the data directory.
    EOS
  end
  
  test do
    system "#{bin}/curator", "--version"
  end
end
