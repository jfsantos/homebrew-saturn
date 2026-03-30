class Sh2ebElfGcc < Formula
  desc "GCC cross-compiler for Sega Saturn (SH2, big-endian, bare-metal ELF)"
  homepage "https://github.com/jfsantos/saturn-sh2-toolchain"
  version "14.2.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/jfsantos/saturn-sh2-toolchain/releases/download/v14.2.0/sh2eb-elf-toolchain-v14.2.0-arm64-apple-darwin.tar.gz"
      sha256 "8c60dc241d66925cfb37b5dcf65aa618cf0b849aa48d0113a81c871f2ed838c5"
    end

    on_intel do
      # Intel Mac build — add when available
      odie "Intel Mac build not available yet. Use Docker or build from source."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jfsantos/saturn-sh2-toolchain/releases/download/v14.2.0/sh2eb-elf-toolchain-v14.2.0-x86_64-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64_LINUX"
    end
  end

  def install
    # The tarball contains the toolchain root directly (bin/, lib/, include/, etc.)
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Sega Saturn SH2 cross-compiler (GCC #{version}).

      The following tools are available:
        sh2eb-elf-gcc       C compiler
        sh2eb-elf-g++       C++ compiler (C++23 support)
        sh2eb-elf-as        Assembler
        sh2eb-elf-ld        Linker
        sh2eb-elf-objcopy   Object file converter

      For use with SaturnRingLib:
        https://github.com/ReyeMe/SaturnRingLib
    EOS
  end

  test do
    (testpath/"test.c").write <<~C
      int main(void) { return 0; }
    C
    system bin/"sh2eb-elf-gcc", "-m2", "-c", "test.c", "-o", "test.o"
    assert_path_exists testpath/"test.o"
  end
end
